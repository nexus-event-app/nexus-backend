package com.nexus.backend.game;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.junit.jupiter.api.Test;

import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;

import static org.assertj.core.api.Assertions.assertThat;

class GameAnswerKeyTest {

    private static final List<String> LANGUAGES = List.of("es", "ca", "en");
    private final GameAnswerKey key = new GameAnswerKey(new ObjectMapper());

    @Test
    void cadaNivelTieneUnaRespuestaPorLetraYLaÑSoloEnCastellano() {
        assertThat(key.levelIds()).hasSize(18);
        for (String level : key.levelIds()) {
            assertThat(key.answersFor(level, "es").orElseThrow()).hasSize(27).containsKey("Ñ");
            assertThat(key.answersFor(level, "ca").orElseThrow()).hasSize(26).doesNotContainKey("Ñ");
            assertThat(key.answersFor(level, "en").orElseThrow()).hasSize(26).doesNotContainKey("Ñ");
        }
    }

    @Test
    void cadaRespuestaLlevaSuLetraYLaSolucionEscritaTalCualSeAcepta() {
        for (String level : key.levelIds()) {
            for (String language : LANGUAGES) {
                key.answersFor(level, language).orElseThrow().forEach((letter, answer) -> {
                    assertThat(answer.solution()).isNotBlank();
                    if (letter.equals("Ñ")) {
                        assertThat(answer.solution().toLowerCase(Locale.ROOT)).contains("ñ");
                    } else {
                        assertThat(answer.answers().getFirst()).contains(letter.toLowerCase(Locale.ROOT));
                    }
                    answer.answers().forEach(text -> assertThat(GameAnswerKey.normalize(text)).isEqualTo(text));
                    assertThat(GameAnswerKey.normalize(answer.solution())).isIn(answer.answers());
                });
            }
        }
    }

    @Test
    void ningunaTematicaRepiteRespuestasEntreSusNivelesNiLasEspecializadasEntreEllas() {
        for (String language : LANGUAGES) {
            Map<String, String> themeOfAnswer = new HashMap<>();
            Map<String, Set<String>> answersByTheme = new HashMap<>();
            for (String level : key.levelIds()) {
                String theme = GameAnswerKey.themeOf(level);
                key.answersFor(level, language).orElseThrow().values().forEach(answer -> answer.answers().forEach(text -> {
                    assertThat(answersByTheme.computeIfAbsent(theme, ignored -> new HashSet<>()).add(text))
                            .as("%s %s repite %s", language, theme, text).isTrue();
                    if (!theme.equals("general")) {
                        String owner = themeOfAnswer.putIfAbsent(text, theme);
                        assertThat(owner == null || owner.equals(theme))
                                .as("%s %s está en %s y en %s", language, text, owner, theme).isTrue();
                    }
                }));
            }
        }
    }

    @Test
    void normalizaComoElJuegoSinMayusculasTildesNiEspacios() {
        assertThat(GameAnswerKey.normalize("  Contraseña ")).isEqualTo("contrasena");
        assertThat(GameAnswerKey.normalize("Fuerza bruta")).isEqualTo("fuerzabruta");
        assertThat(GameAnswerKey.normalize("max-width")).isEqualTo("maxwidth");
        assertThat(GameAnswerKey.normalize(null)).isEmpty();
    }

    @Test
    void soloJuniorYProDanInsigniaYSeNecesitaElNoventaPorCiento() {
        assertThat(GameAnswerKey.awardsBadge("junior")).isTrue();
        assertThat(GameAnswerKey.awardsBadge("cyber-pro")).isTrue();
        assertThat(GameAnswerKey.awardsBadge("basics")).isFalse();
        assertThat(GameAnswerKey.awardsBadge("cyber-basics")).isFalse();
        assertThat(GameAnswerKey.neededToPass(27)).isEqualTo(25);
        assertThat(GameAnswerKey.neededToPass(26)).isEqualTo(24);
    }
}
