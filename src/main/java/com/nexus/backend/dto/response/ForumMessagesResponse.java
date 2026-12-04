package com.nexus.backend.dto.response;

import java.util.List;

public record ForumMessagesResponse(List<ForumMessageResponse> messages, boolean hasMore) {
}
