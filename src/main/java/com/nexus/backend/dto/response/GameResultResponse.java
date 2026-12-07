package com.nexus.backend.dto.response;

import java.util.List;

public record GameResultResponse(
        int correct,
        int total,
        int needed,
        boolean passed,
        boolean achievementSaved,
        List<Letter> letters) {

    public record Letter(String letter, String verdict, String solution) {
    }
}
