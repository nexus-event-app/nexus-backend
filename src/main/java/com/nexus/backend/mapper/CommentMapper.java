package com.nexus.backend.mapper;

import com.nexus.backend.dto.request.CreateCommentRequest;
import com.nexus.backend.dto.response.CommentResponse;
import com.nexus.backend.entity.Comment;
import com.nexus.backend.entity.Discussion;
import com.nexus.backend.entity.User;
import com.nexus.backend.util.TextUtil;
import org.springframework.stereotype.Component;

@Component
public class CommentMapper {

    public Comment toEntity(CreateCommentRequest request, Discussion discussion, User author) {
        Comment comment = new Comment();
        comment.setContent(request.getContent());
        comment.setDiscussion(discussion);
        comment.setAuthor(author);
        comment.setLikesCount(0);
        return comment;
    }

    public CommentResponse toResponse(Comment comment, int likesCount, boolean likedByCurrentUser) {
        User author = comment.getAuthor();
        Comment replyTo = comment.getReplyTo();
        boolean quotes = replyTo != null && !replyTo.isHeld();
        return CommentResponse.builder()
                .id(comment.getId())
                .content(comment.getContent())
                .discussionId(comment.getDiscussion().getId())
                .replyToCommentId(quotes ? replyTo.getId() : null)
                .replyToAuthorName(quotes ? replyTo.getAuthor().getName() : null)
                .replyToExcerpt(quotes ? TextUtil.truncate(TextUtil.cleanLine(replyTo.getContent()), 90) : null)
                .authorId(author.getId())
                .authorName(author.getName())
                .authorAvatarUrl(author.getAvatarUrl())
                .authorDeleted(author.isDeleted())
                .held(comment.isHeld())
                .likesCount(likesCount)
                .isLikedByCurrentUser(likedByCurrentUser)
                .createdAt(comment.getCreatedAt())
                .updatedAt(comment.getUpdatedAt())
                .build();
    }
}
