package com.nexus.backend.controller;

import com.nexus.backend.dto.request.GameResultRequest;
import com.nexus.backend.dto.response.GameResultResponse;
import com.nexus.backend.security.UserDetail;
import com.nexus.backend.service.GameService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/game")
@RequiredArgsConstructor
public class GameController {

    private final GameService gameService;

    @PostMapping("/results")
    public ResponseEntity<GameResultResponse> grade(@Valid @RequestBody GameResultRequest request,
                                                    @AuthenticationPrincipal UserDetail principal) {
        return ResponseEntity.ok(gameService.grade(request, principal));
    }
}
