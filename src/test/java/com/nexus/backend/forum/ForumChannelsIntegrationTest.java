package com.nexus.backend.forum;

import com.nexus.backend.entity.User;
import com.nexus.backend.support.TestUsers;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.http.MediaType;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.web.servlet.MockMvc;

import static org.hamcrest.Matchers.hasItem;
import static org.hamcrest.Matchers.nullValue;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@SpringBootTest
@AutoConfigureMockMvc
@ActiveProfiles("test")
class ForumChannelsIntegrationTest {

    @Autowired
    private MockMvc mvc;
    @Autowired
    private TestUsers users;

    @Test
    void aProjectKeepsItsDemoAndCodeLinks() throws Exception {
        User author = users.create("Usuario de prueba", User.Role.USER, false);
        mvc.perform(post("/api/discussions").header("Authorization", users.bearer(author))
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(body("PROYECTOS", "https://recetario.example.com", "https://github.com/ejemplo/recetario")))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.category").value("PROYECTOS"))
                .andExpect(jsonPath("$.demoUrl").value("https://recetario.example.com"))
                .andExpect(jsonPath("$.repoUrl").value("https://github.com/ejemplo/recetario"));
    }

    @Test
    void linksAreOnlyKeptInTheShowcaseChannels() throws Exception {
        User author = users.create("Usuario de prueba", User.Role.USER, false);
        mvc.perform(post("/api/discussions").header("Authorization", users.bearer(author))
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(body("PRESENTACIONES", "https://recetario.example.com", "https://github.com/ejemplo/recetario")))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.demoUrl").value(nullValue()))
                .andExpect(jsonPath("$.repoUrl").value(nullValue()));
    }

    @Test
    void aLinkMustBeASecureWebAddress() throws Exception {
        User author = users.create("Usuario de prueba", User.Role.USER, false);
        mvc.perform(post("/api/discussions").header("Authorization", users.bearer(author))
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(body("PORTFOLIO", "javascript:alert(1)", "")))
                .andExpect(status().isBadRequest());
    }

    @Test
    void theNewChannelsCanBeListed() throws Exception {
        User author = users.create("Usuario de prueba", User.Role.USER, false);
        mvc.perform(post("/api/discussions").header("Authorization", users.bearer(author))
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(body("PORTFOLIO", "https://mi-portfolio.example.com", "")))
                .andExpect(status().isCreated());
        mvc.perform(get("/api/discussions").param("category", "PORTFOLIO"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.content[*].category").value(hasItem("PORTFOLIO")));
    }

    private String body(String category, String demoUrl, String repoUrl) {
        return """
                {"title":"Mi primer proyecto","content":"Lo he terminado después del bootcamp","category":"%s","demoUrl":"%s","repoUrl":"%s"}
                """.formatted(category, demoUrl, repoUrl);
    }
}
