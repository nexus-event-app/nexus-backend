package com.nexus.backend.game;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import java.util.List;
import java.util.Set;

@Component
public class GamePublication {

    private final Set<String> publishedThemes;

    public GamePublication(@Value("${app.game.published-themes}") List<String> publishedThemes) {
        this.publishedThemes = Set.copyOf(publishedThemes);
    }

    public boolean isPublished(String levelId) {
        return publishedThemes.contains(GameAnswerKey.themeOf(levelId));
    }
}
