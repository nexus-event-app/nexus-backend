package com.nexus.backend.forum;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.nexus.backend.entity.User;
import com.nexus.backend.repository.DiscussionRepository;
import com.nexus.backend.repository.projection.SitemapEntry;
import com.nexus.backend.support.TestUsers;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.data.domain.PageRequest;
import org.springframework.http.MediaType;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.web.servlet.MockMvc;

import java.util.ArrayList;
import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.hasItem;
import static org.hamcrest.Matchers.hasSize;
import static org.hamcrest.Matchers.not;
import static org.hamcrest.Matchers.notNullValue;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@SpringBootTest
@AutoConfigureMockMvc
@ActiveProfiles("test")
class ForumChatIntegrationTest {

    @Autowired
    private MockMvc mvc;
    @Autowired
    private ObjectMapper objectMapper;
    @Autowired
    private DiscussionRepository discussionRepository;
    @Autowired
    private TestUsers users;

    @Test
    void anyoneCanReadAChannelButOnlyAccountsCanWrite() throws Exception {
        User author = users.create("Usuario de prueba", User.Role.USER, true);
        send(author, message("GENERAL", "Hola, ¿alguien más aprendiendo Java?"));

        mvc.perform(get("/api/forum/channels/GENERAL/messages"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.messages[*].content").value(hasItem("Hola, ¿alguien más aprendiendo Java?")));
        mvc.perform(post("/api/forum/messages").contentType(MediaType.APPLICATION_JSON)
                        .content(message("GENERAL", "Sin cuenta no se puede")))
                .andExpect(status().isUnauthorized());
    }

    @Test
    void aMessageNeedsNoTitleAndStaysOutOfTheSitemap() throws Exception {
        User author = users.create("Usuario de prueba", User.Role.USER, true);
        JsonNode sent = send(author, message("PRESENTACIONES", "Soy de Valencia y acabo de terminar un bootcamp de frontend"));

        assertThat(sent.get("kind").asText()).isEqualTo("DISCUSSION");
        assertThat(sent.get("title").isNull()).isTrue();
        assertThat(sent.get("discussionSlug").asText()).startsWith("soy-de-valencia");
        List<SitemapEntry> sitemap = discussionRepository.findSitemapEntries(PageRequest.of(0, 1000));
        assertThat(sitemap).noneMatch(entry -> entry.getId().equals(sent.get("id").asLong()));
        mvc.perform(get("/api/discussions/" + sent.get("id").asLong()))
                .andExpect(jsonPath("$.titled").value(false));
    }

    @Test
    void repliesQuoteTheMessageTheyAnswerAndNotifyItsAuthor() throws Exception {
        User noa = users.create("Noa", User.Role.USER, true);
        User sam = users.create("Sam", User.Role.USER, true);
        User alex = users.create("Alex", User.Role.USER, true);
        JsonNode question = send(noa, message("AYUDA_TECNICA", "¿Qué API pública usáis para practicar?"));
        JsonNode answer = send(sam, reply("AYUDA_TECNICA", "PokeAPI no pide clave.", "DISCUSSION", question.get("id").asLong()));
        JsonNode followUp = send(alex, reply("AYUDA_TECNICA", "Y TheMealDB tampoco.", "COMMENT", answer.get("id").asLong()));

        assertThat(answer.get("kind").asText()).isEqualTo("COMMENT");
        assertThat(answer.get("replyTo").get("kind").asText()).isEqualTo("DISCUSSION");
        assertThat(answer.get("replyTo").get("authorName").asText()).isEqualTo("Noa");
        assertThat(followUp.get("replyTo").get("kind").asText()).isEqualTo("COMMENT");
        assertThat(followUp.get("replyTo").get("excerpt").asText()).isEqualTo("PokeAPI no pide clave.");
        assertThat(followUp.get("discussionId").asLong()).isEqualTo(question.get("id").asLong());

        mvc.perform(get("/api/notifications").header("Authorization", users.bearer(sam)))
                .andExpect(jsonPath("$.content", hasSize(1)))
                .andExpect(jsonPath("$.content[0].type").value("REPLY"));
        mvc.perform(get("/api/notifications").header("Authorization", users.bearer(noa)))
                .andExpect(jsonPath("$.content", hasSize(2)))
                .andExpect(jsonPath("$.content[*].type").value(not(hasItem("REPLY"))));
        mvc.perform(get("/api/comments/discussion/" + question.get("id").asLong()))
                .andExpect(jsonPath("$[1].replyToAuthorName").value("Sam"))
                .andExpect(jsonPath("$[1].replyToExcerpt").value("PokeAPI no pide clave."));
    }

    @Test
    void replyingToTheAuthorOfTheDiscussionSendsOnlyOneNotice() throws Exception {
        User noa = users.create("Noa", User.Role.USER, true);
        User sam = users.create("Sam", User.Role.USER, true);
        JsonNode question = send(noa, message("RECURSOS", "Os dejo una guía de Git que me encantó"));
        JsonNode thanks = send(noa, reply("RECURSOS", "Y aquí la segunda parte.", "DISCUSSION", question.get("id").asLong()));
        send(sam, reply("RECURSOS", "¡Gracias por las dos!", "COMMENT", thanks.get("id").asLong()));

        mvc.perform(get("/api/notifications").header("Authorization", users.bearer(noa)))
                .andExpect(jsonPath("$.content", hasSize(1)))
                .andExpect(jsonPath("$.content[0].type").value("REPLY"));
    }

    @Test
    void theChannelMixesDiscussionsAndRepliesInOrderAndPagesBackwards() throws Exception {
        User author = users.create("Usuario de prueba", User.Role.USER, true);
        JsonNode first = send(author, message("NETWORKING", "Primero: busco equipo para un hackathon"));
        send(author, reply("NETWORKING", "Segundo: somos ya tres", "DISCUSSION", first.get("id").asLong()));
        send(author, message("NETWORKING", "Tercero: ¿quién va al meetup de Madrid?"));
        send(author, message("GENERAL", "Este va a otro tema"));

        JsonNode latest = read("/api/forum/channels/NETWORKING/messages?size=2");
        List<String> contents = contents(latest);
        assertThat(contents).containsExactly("Segundo: somos ya tres", "Tercero: ¿quién va al meetup de Madrid?");
        assertThat(latest.get("hasMore").asBoolean()).isTrue();

        String before = latest.get("messages").get(0).get("createdAt").asText();
        JsonNode older = read("/api/forum/channels/NETWORKING/messages?size=2&before=" + before);
        assertThat(contents(older)).contains("Primero: busco equipo para un hackathon")
                .doesNotContain("Segundo: somos ya tres", "Este va a otro tema");
    }

    @Test
    void linksAreOnlyKeptInTheShowcaseChannels() throws Exception {
        User author = users.create("Usuario de prueba", User.Role.USER, true);
        JsonNode project = send(author, """
                {"category":"PROYECTOS","content":"Mi app de recetas","demoUrl":"https://recetas.example.com","repoUrl":"https://github.com/ejemplo/recetas"}
                """);
        JsonNode general = send(author, """
                {"category":"GENERAL","content":"Un enlace que no toca","demoUrl":"https://recetas.example.com"}
                """);

        assertThat(project.get("demoUrl").asText()).isEqualTo("https://recetas.example.com");
        assertThat(project.get("repoUrl").asText()).isEqualTo("https://github.com/ejemplo/recetas");
        assertThat(general.get("demoUrl").isNull()).isTrue();
        mvc.perform(post("/api/forum/messages").header("Authorization", users.bearer(author))
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"category\":\"PORTFOLIO\",\"content\":\"Mi web\",\"demoUrl\":\"javascript:alert(1)\"}"))
                .andExpect(status().isBadRequest());
    }

    @Test
    void anIncompleteOrMissingReplyIsRejected() throws Exception {
        User author = users.create("Usuario de prueba", User.Role.USER, true);
        mvc.perform(post("/api/forum/messages").header("Authorization", users.bearer(author))
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"category\":\"GENERAL\",\"content\":\"Hola\",\"replyToKind\":\"COMMENT\"}"))
                .andExpect(status().isBadRequest());
        mvc.perform(post("/api/forum/messages").header("Authorization", users.bearer(author))
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(reply("GENERAL", "Hola", "COMMENT", 999_999_999L)))
                .andExpect(status().isNotFound());
        mvc.perform(post("/api/forum/messages").header("Authorization", users.bearer(author))
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(message("GENERAL", "   ")))
                .andExpect(status().isBadRequest());
    }

    @Test
    void theActivityOfEachChannelCanBeReadWithoutAnAccount() throws Exception {
        User author = users.create("Usuario de prueba", User.Role.USER, true);
        send(author, message("EXPERIENCIAS", "Hoy he tenido mi primera entrevista"));

        mvc.perform(get("/api/forum/channels/activity"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.EXPERIENCIAS").value(notNullValue()));
    }

    @Test
    void theHomePageReadsTheLatestMessagesOfEveryChannelWithoutAnAccount() throws Exception {
        User author = users.create("Usuario de prueba", User.Role.USER, true);
        JsonNode hello = send(author, message("PRESENTACIONES", "Hola, empiezo hoy con JavaScript"));
        send(author, message("PROYECTOS", "Mi primera web con React"));
        send(author, reply("PRESENTACIONES", "Bienvenida a la comunidad", "DISCUSSION", hello.get("id").asLong()));

        JsonNode latest = read("/api/forum/messages/latest?size=2");
        assertThat(latest).hasSize(2);
        assertThat(latest.get(0).get("content").asText()).isEqualTo("Bienvenida a la comunidad");
        assertThat(latest.get(0).get("replyTo").get("kind").asText()).isEqualTo("DISCUSSION");
        assertThat(latest.get(1).get("content").asText()).isEqualTo("Mi primera web con React");
        assertThat(latest.get(1).get("category").asText()).isEqualTo("PROYECTOS");
    }

    private JsonNode send(User author, String body) throws Exception {
        String response = mvc.perform(post("/api/forum/messages").header("Authorization", users.bearer(author))
                        .contentType(MediaType.APPLICATION_JSON).content(body))
                .andExpect(status().isCreated())
                .andReturn().getResponse().getContentAsString();
        return objectMapper.readTree(response);
    }

    private JsonNode read(String path) throws Exception {
        return objectMapper.readTree(mvc.perform(get(path)).andExpect(status().isOk())
                .andReturn().getResponse().getContentAsString());
    }

    private static List<String> contents(JsonNode page) {
        List<String> contents = new ArrayList<>();
        page.get("messages").forEach(message -> contents.add(message.get("content").asText()));
        return contents;
    }

    private static String message(String category, String content) {
        return "{\"category\":\"%s\",\"content\":\"%s\"}".formatted(category, content);
    }

    private static String reply(String category, String content, String kind, long id) {
        return "{\"category\":\"%s\",\"content\":\"%s\",\"replyToKind\":\"%s\",\"replyToId\":%d}"
                .formatted(category, content, kind, id);
    }
}
