package com.nexus.backend.dto.response;

import com.nexus.backend.enums.DiscussionCategory;
import com.nexus.backend.enums.ForumMessageKind;
import lombok.Builder;

import java.time.LocalDateTime;

@Builder
public record ForumMessageResponse(
        ForumMessageKind kind,
        Long id,
        Long discussionId,
        String discussionSlug,
        String title,
        String content,
        DiscussionCategory category,
        String demoUrl,
        String repoUrl,
        Long authorId,
        String authorName,
        String authorAvatarUrl,
        boolean authorDeleted,
        boolean held,
        int likesCount,
        boolean likedByCurrentUser,
        ReplyPreview replyTo,
        LocalDateTime createdAt) {

    public record ReplyPreview(ForumMessageKind kind, Long id, String authorName, boolean authorDeleted,
                               String excerpt) {
    }
}
