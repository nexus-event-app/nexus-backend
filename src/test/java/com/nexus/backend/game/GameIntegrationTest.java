package com.nexus.backend.game;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.nexus.backend.entity.User;
import com.nexus.backend.repository.GameAchievementRepository;
import com.nexus.backend.support.TestUsers;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.http.MediaType;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.context.TestPropertySource;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.request.MockHttpServletRequestBuilder;

import java.util.LinkedHashMap;
import java.util.Map;

import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.contains;
import static org.hamcrest.Matchers.hasSize;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.put;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@SpringBootTest
@AutoConfigureMockMvc
@ActiveProfiles("test")
@TestPropertySource(properties = "app.game.published-themes=general,cyber")
class GameIntegrationTest {

    private static final String RESULTS = "/api/game/results";

    @Autowired
    private MockMvc mvc;
    @Autowired
    private TestUsers users;
    @Autowired
    private GameAnswerKey answerKey;
    @Autowired
    private GameAchievementRepository achievements;
    @Autowired
    private ObjectMapper objectMapper;

    @Test
    void corrigeSinCuentaYDevuelveLasSolucionesSinGuardarNada() throws Exception {
        Map<String, String> answers = correctAnswers("basics", "es", 4);
        answers.put("A", " Api ");
        answers.put("B", "error");
        answers.remove("C");

        mvc.perform(grade("basics", "es", answers))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.total").value(27))
                .andExpect(jsonPath("$.needed").value(25))
                .andExpect(jsonPath("$.correct").value(24))
                .andExpect(jsonPath("$.passed").value(false))
                .andExpect(jsonPath("$.achievementSaved").value(false))
                .andExpect(jsonPath("$.letters", hasSize(27)))
                .andExpect(jsonPath("$.letters[0].letter").value("A"))
                .andExpect(jsonPath("$.letters[0].verdict").value("correct"))
                .andExpect(jsonPath("$.letters[0].solution").doesNotExist())
                .andExpect(jsonPath("$.letters[1].verdict").value("wrong"))
                .andExpect(jsonPath("$.letters[1].solution").value("bug"))
                .andExpect(jsonPath("$.letters[2].verdict").value("blank"))
                .andExpect(jsonPath("$.letters[2].solution").isNotEmpty())
                .andExpect(jsonPath("$.letters[3].verdict").value("wrong"));
    }

    @Test
    void alSuperarJuniorOProConSesionSeGuardaElLogroUnaSolaVez() throws Exception {
        User ana = users.create("Ana", User.Role.USER, true);
        String bearer = users.bearer(ana);

        mvc.perform(grade("cyber-basics", "es", correctAnswers("cyber-basics", "es", 0)).header("Authorization", bearer))
                .andExpect(jsonPath("$.passed").value(true))
                .andExpect(jsonPath("$.achievementSaved").value(false));
        mvc.perform(grade("cyber-junior", "ca", correctAnswers("cyber-junior", "ca", 2)).header("Authorization", bearer))
                .andExpect(jsonPath("$.passed").value(true))
                .andExpect(jsonPath("$.achievementSaved").value(true));
        mvc.perform(grade("cyber-junior", "en", correctAnswers("cyber-junior", "en", 0)).header("Authorization", bearer))
                .andExpect(jsonPath("$.achievementSaved").value(true));
        mvc.perform(grade("pro", "es", correctAnswers("pro", "es", 3)).header("Authorization", bearer))
                .andExpect(jsonPath("$.passed").value(false))
                .andExpect(jsonPath("$.achievementSaved").value(false));

        assertThat(achievements.findLevelIdsByUserId(ana.getId())).containsExactly("cyber-junior");
    }

    @Test
    void losLogrosSoloSeVenEnElPerfilPublicoSiLaPersonaLoActiva() throws Exception {
        User ana = users.create("Ana", User.Role.USER, true);
        String bearer = users.bearer(ana);
        String viewer = users.bearer(users.create("Luis", User.Role.USER, true));
        mvc.perform(grade("junior", "es", correctAnswers("junior", "es", 0)).header("Authorization", bearer));

        mvc.perform(get("/api/profile").header("Authorization", bearer))
                .andExpect(jsonPath("$.achievements", contains("junior")))
                .andExpect(jsonPath("$.showAchievements").value(false));
        mvc.perform(get("/api/users/" + ana.getId()).header("Authorization", viewer))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.achievements").doesNotExist())
                .andExpect(jsonPath("$.showAchievements").doesNotExist());

        mvc.perform(put("/api/profile").header("Authorization", bearer).contentType(MediaType.APPLICATION_JSON)
                        .content("{\"name\":\"Ana\",\"showAchievements\":true}"))
                .andExpect(jsonPath("$.showAchievements").value(true));
        mvc.perform(get("/api/users/" + ana.getId()).header("Authorization", viewer))
                .andExpect(jsonPath("$.achievements", contains("junior")));

        mvc.perform(put("/api/profile").header("Authorization", bearer).contentType(MediaType.APPLICATION_JSON)
                        .content("{\"name\":\"Ana López\"}"))
                .andExpect(jsonPath("$.showAchievements").value(true));
    }

    @Test
    void rechazaNivelesIdiomasYRespuestasNoValidos() throws Exception {
        mvc.perform(grade("inventado", "es", Map.of())).andExpect(status().isBadRequest());
        mvc.perform(grade("frontend-pro", "es", correctAnswers("frontend-pro", "es", 0)))
                .andExpect(status().isBadRequest());
        mvc.perform(grade("basics", "fr", Map.of())).andExpect(status().isBadRequest());
        mvc.perform(grade("basics", "es", Map.of("A", "x".repeat(101)))).andExpect(status().isBadRequest());
        mvc.perform(grade("basics", "es", Map.of("AB", "api"))).andExpect(status().isBadRequest());
        mvc.perform(post(RESULTS).contentType(MediaType.APPLICATION_JSON).content("{\"levelId\":\"basics\",\"language\":\"es\"}"))
                .andExpect(status().isBadRequest());
    }

    private Map<String, String> correctAnswers(String level, String language, int wrong) {
        Map<String, String> answers = new LinkedHashMap<>();
        answerKey.answersFor(level, language).orElseThrow()
                .forEach((letter, answer) -> answers.put(letter, answers.size() < wrong ? "nada" : answer.solution()));
        return answers;
    }

    private MockHttpServletRequestBuilder grade(String level, String language, Map<String, String> answers)
            throws Exception {
        return post(RESULTS).contentType(MediaType.APPLICATION_JSON)
                .content(objectMapper.writeValueAsString(Map.of("levelId", level, "language", language, "answers", answers)));
    }
}
