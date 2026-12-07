package com.nexus.backend.service;

import com.nexus.backend.dto.request.GameResultRequest;
import com.nexus.backend.dto.response.GameResultResponse;
import com.nexus.backend.security.UserDetail;

public interface GameService {

    GameResultResponse grade(GameResultRequest request, UserDetail actor);
}
