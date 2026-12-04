package com.nexus.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CommentResponse {

    private Long id;
    private String content;
    private Long discussionId;
    private Long replyToCommentId;
    private String replyToAuthorName;
    private String replyToExcerpt;
    private Long authorId;
    private String authorName;
    private String authorAvatarUrl;
    private boolean authorDeleted;
    private boolean held;
    private Integer likesCount;
    private Boolean isLikedByCurrentUser;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
}
