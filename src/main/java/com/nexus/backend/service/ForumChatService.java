package com.nexus.backend.service;

import com.nexus.backend.dto.request.PostForumMessageRequest;
import com.nexus.backend.dto.response.ForumMessageResponse;
import com.nexus.backend.dto.response.ForumMessagesResponse;
import com.nexus.backend.enums.DiscussionCategory;
import com.nexus.backend.security.UserDetail;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;

public interface ForumChatService {

    ForumMessagesResponse getChannelMessages(DiscussionCategory category, LocalDateTime before, int size, UserDetail viewer);

    ForumMessageResponse postMessage(PostForumMessageRequest request, UserDetail actor);

    Map<DiscussionCategory, LocalDateTime> getLatestActivity();

    List<ForumMessageResponse> getLatestMessages(int size);
}
