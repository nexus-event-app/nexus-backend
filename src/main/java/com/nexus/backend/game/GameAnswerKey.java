package com.nexus.backend.game;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.core.io.ClassPathResource;
import org.springframework.stereotype.Component;

import java.io.IOException;
import java.io.InputStream;
import java.io.UncheckedIOException;
import java.text.Normalizer;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.regex.Pattern;

@Component
public class GameAnswerKey {

    public static final String SOURCE = "game/respuestas.json";
    public static final double PASS_RATIO = 0.9;
    private static final Set<String> BADGE_LEVELS = Set.of("junior", "pro");
    private static final Pattern MARKS = Pattern.compile("\\p{M}");
    private static final Pattern NOT_ALPHANUMERIC = Pattern.compile("[^a-z0-9]");

    public record Answer(List<String> answers, String solution) {
    }

    private final Map<String, Map<String, Map<String, Answer>>> levels;

    public GameAnswerKey(ObjectMapper objectMapper) {
        try (InputStream input = new ClassPathResource(SOURCE).getInputStream()) {
            levels = objectMapper.readValue(input, new TypeReference<>() { });
        } catch (IOException e) {
            throw new UncheckedIOException("No se han podido leer las respuestas del juego", e);
        }
    }

    public Set<String> levelIds() {
        return levels.keySet();
    }

    public Optional<Map<String, Answer>> answersFor(String levelId, String language) {
        return Optional.ofNullable(levels.get(levelId)).map(byLanguage -> byLanguage.get(language));
    }

    public static boolean awardsBadge(String levelId) {
        return BADGE_LEVELS.contains(levelId.substring(levelId.lastIndexOf('-') + 1));
    }

    public static String themeOf(String levelId) {
        int dash = levelId.indexOf('-');
        return dash < 0 ? "general" : levelId.substring(0, dash);
    }

    public static int neededToPass(int total) {
        return (int) Math.ceil(total * PASS_RATIO);
    }

    public static String normalize(String text) {
        if (text == null) {
            return "";
        }
        String withoutMarks = MARKS.matcher(Normalizer.normalize(text.toLowerCase(Locale.ROOT), Normalizer.Form.NFD))
                .replaceAll("");
        return NOT_ALPHANUMERIC.matcher(withoutMarks).replaceAll("");
    }
}
