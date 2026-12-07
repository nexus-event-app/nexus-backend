package com.nexus.backend.dto.response;

import com.fasterxml.jackson.annotation.JsonInclude;

import java.util.List;

public record GameResultResponse(
        int correct,
        int total,
        int needed,
        boolean passed,
        boolean achievementSaved,
        List<Letter> letters) {

    @JsonInclude(JsonInclude.Include.NON_NULL)
    public record Letter(String letter, String verdict, String solution) {
    }
}
