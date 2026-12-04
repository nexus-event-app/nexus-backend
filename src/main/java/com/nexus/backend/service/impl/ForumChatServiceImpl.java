package com.nexus.backend.service.impl;

import com.nexus.backend.dto.request.PostForumMessageRequest;
import com.nexus.backend.dto.response.ForumMessageResponse;
import com.nexus.backend.dto.response.ForumMessageResponse.ReplyPreview;
import com.nexus.backend.dto.response.ForumMessagesResponse;
import com.nexus.backend.entity.Comment;
import com.nexus.backend.entity.Discussion;
import com.nexus.backend.entity.User;
import com.nexus.backend.enums.DiscussionCategory;
import com.nexus.backend.enums.ForumMessageKind;
import com.nexus.backend.enums.ReportTargetType;
import com.nexus.backend.exception.ResourceNotFoundException;
import com.nexus.backend.moderation.ContentModeration;
import com.nexus.backend.repository.CommentLikeRepository;
import com.nexus.backend.repository.CommentRepository;
import com.nexus.backend.repository.DiscussionLikeRepository;
import com.nexus.backend.repository.DiscussionRepository;
import com.nexus.backend.repository.UserRepository;
import com.nexus.backend.security.UserDetail;
import com.nexus.backend.service.AccountService;
import com.nexus.backend.service.ForumChatService;
import com.nexus.backend.service.NotificationService;
import com.nexus.backend.util.SlugUtil;
import com.nexus.backend.util.TextUtil;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.EnumMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

@Service
@RequiredArgsConstructor
public class ForumChatServiceImpl implements ForumChatService {

    private static final int MAX_PAGE_SIZE = 50;
    private static final int MAX_LATEST_SIZE = 10;
    private static final int TITLE_LENGTH = 80;
    private static final int EXCERPT_LENGTH = 90;
    private static final long NO_VIEWER = -1L;
    private static final Comparator<ForumMessageResponse> NEWEST_FIRST = Comparator
            .comparing(ForumMessageResponse::createdAt)
            .thenComparing(ForumMessageResponse::kind)
            .thenComparing(ForumMessageResponse::id)
            .reversed();

    private final AccountService accountService;
    private final DiscussionRepository discussionRepository;
    private final CommentRepository commentRepository;
    private final DiscussionLikeRepository discussionLikeRepository;
    private final CommentLikeRepository commentLikeRepository;
    private final UserRepository userRepository;
    private final NotificationService notificationService;
    private final ContentModeration contentModeration;

    @Override
    @Transactional(readOnly = true)
    public ForumMessagesResponse getChannelMessages(DiscussionCategory category, LocalDateTime before, int size,
                                                    UserDetail viewer) {
        int limit = Math.max(1, Math.min(size, MAX_PAGE_SIZE));
        LocalDateTime cursor = before == null ? LocalDateTime.now().plusMinutes(1) : before;
        Long viewerId = viewer == null ? NO_VIEWER : viewer.getId();
        PageRequest firstRows = PageRequest.of(0, limit + 1);

        List<Discussion> discussions = discussionRepository.findChannelMessages(category, cursor, viewerId, firstRows);
        List<Comment> comments = commentRepository.findChannelMessages(category, cursor, viewerId, firstRows);
        Set<Long> likedDiscussions = likedDiscussions(discussions, viewer);
        Set<Long> likedComments = likedComments(comments, viewer);

        List<ForumMessageResponse> merged = new ArrayList<>();
        discussions.forEach(discussion -> merged.add(toMessage(discussion, likedDiscussions.contains(discussion.getId()))));
        comments.forEach(comment -> merged.add(toMessage(comment, likedComments.contains(comment.getId()))));
        merged.sort(NEWEST_FIRST);

        boolean hasMore = merged.size() > limit;
        List<ForumMessageResponse> page = new ArrayList<>(merged.subList(0, Math.min(limit, merged.size())));
        page.sort(NEWEST_FIRST.reversed());
        return new ForumMessagesResponse(page, hasMore);
    }

    @Override
    @Transactional
    public ForumMessageResponse postMessage(PostForumMessageRequest request, UserDetail actor) {
        accountService.assertCanParticipate(actor);
        User author = userRepository.getSessionUser(actor.getId());
        List<String> heldWords = contentModeration.wordsToHold(actor, request.getContent());
        if (request.isReply()) {
            return postReply(request, author, heldWords);
        }
        return postNewMessage(request, author, heldWords);
    }

    @Override
    @Transactional(readOnly = true)
    public Map<DiscussionCategory, LocalDateTime> getLatestActivity() {
        Map<DiscussionCategory, LocalDateTime> latest = new EnumMap<>(DiscussionCategory.class);
        List<Object[]> rows = new ArrayList<>(discussionRepository.findLatestActivityByCategory());
        rows.addAll(commentRepository.findLatestActivityByCategory());
        for (Object[] row : rows) {
            latest.merge((DiscussionCategory) row[0], (LocalDateTime) row[1],
                    (current, candidate) -> candidate.isAfter(current) ? candidate : current);
        }
        return latest;
    }

    @Override
    @Transactional(readOnly = true)
    public List<ForumMessageResponse> getLatestMessages(int size) {
        int limit = Math.max(1, Math.min(size, MAX_LATEST_SIZE));
        PageRequest firstRows = PageRequest.of(0, limit);
        List<ForumMessageResponse> merged = new ArrayList<>();
        discussionRepository.findLatestMessages(firstRows).forEach(discussion -> merged.add(toMessage(discussion, false)));
        commentRepository.findLatestMessages(firstRows).forEach(comment -> merged.add(toMessage(comment, false)));
        merged.sort(NEWEST_FIRST);
        return List.copyOf(merged.subList(0, Math.min(limit, merged.size())));
    }

    private ForumMessageResponse postNewMessage(PostForumMessageRequest request, User author, List<String> heldWords) {
        DiscussionCategory category = request.getCategory();
        Discussion discussion = new Discussion();
        discussion.setTitle(TextUtil.truncate(TextUtil.cleanLine(request.getContent()), TITLE_LENGTH));
        discussion.setTitled(false);
        discussion.setContent(request.getContent());
        discussion.setCategory(category);
        discussion.setAuthor(author);
        discussion.setLikesCount(0);
        discussion.setDemoUrl(category.isShowcase() ? request.getDemoUrl() : null);
        discussion.setRepoUrl(category.isShowcase() ? request.getRepoUrl() : null);
        discussion.setIsActive(heldWords.isEmpty());
        discussion.setHeld(!heldWords.isEmpty());
        Discussion saved = discussionRepository.save(discussion);
        if (saved.isHeld()) {
            contentModeration.holdForReview(ReportTargetType.DISCUSSION, saved.getId(), saved.getTitle(),
                    saved.getContent(), heldWords);
        }
        return toMessage(saved, false);
    }

    private ForumMessageResponse postReply(PostForumMessageRequest request, User author, List<String> heldWords) {
        Comment replyTo = null;
        Discussion discussion;
        if (request.getReplyToKind() == ForumMessageKind.COMMENT) {
            replyTo = commentRepository.findById(request.getReplyToId())
                    .filter(comment -> !comment.isHeld() && comment.getDiscussion().isVisible())
                    .orElseThrow(() -> new ResourceNotFoundException("error.comment.notFound"));
            discussion = replyTo.getDiscussion();
        } else {
            discussion = discussionRepository.findById(request.getReplyToId())
                    .filter(Discussion::isVisible)
                    .orElseThrow(() -> new ResourceNotFoundException("error.discussion.notFound"));
        }

        Comment comment = new Comment();
        comment.setContent(request.getContent());
        comment.setDiscussion(discussion);
        comment.setReplyTo(replyTo);
        comment.setAuthor(author);
        comment.setLikesCount(0);
        comment.setHeld(!heldWords.isEmpty());
        Comment saved = commentRepository.save(comment);
        if (saved.isHeld()) {
            contentModeration.holdForReview(ReportTargetType.COMMENT, saved.getId(), discussion.getTitle(),
                    saved.getContent(), heldWords);
        } else {
            notificationService.notifyNewComment(saved);
        }
        return toMessage(saved, false);
    }

    private ForumMessageResponse toMessage(Discussion discussion, boolean liked) {
        User author = discussion.getAuthor();
        return ForumMessageResponse.builder()
                .kind(ForumMessageKind.DISCUSSION)
                .id(discussion.getId())
                .discussionId(discussion.getId())
                .discussionSlug(SlugUtil.slugify(discussion.getTitle()))
                .title(discussion.isTitled() ? discussion.getTitle() : null)
                .content(discussion.getContent())
                .category(discussion.getCategory())
                .demoUrl(discussion.getDemoUrl())
                .repoUrl(discussion.getRepoUrl())
                .authorId(author.getId())
                .authorName(author.getName())
                .authorAvatarUrl(author.getAvatarUrl())
                .authorDeleted(author.isDeleted())
                .held(discussion.isHeld())
                .likesCount(discussion.getLikesCount())
                .likedByCurrentUser(liked)
                .createdAt(discussion.getCreatedAt())
                .build();
    }

    private ForumMessageResponse toMessage(Comment comment, boolean liked) {
        User author = comment.getAuthor();
        Discussion discussion = comment.getDiscussion();
        return ForumMessageResponse.builder()
                .kind(ForumMessageKind.COMMENT)
                .id(comment.getId())
                .discussionId(discussion.getId())
                .discussionSlug(SlugUtil.slugify(discussion.getTitle()))
                .content(comment.getContent())
                .category(discussion.getCategory())
                .authorId(author.getId())
                .authorName(author.getName())
                .authorAvatarUrl(author.getAvatarUrl())
                .authorDeleted(author.isDeleted())
                .held(comment.isHeld())
                .likesCount(comment.getLikesCount())
                .likedByCurrentUser(liked)
                .replyTo(previewOf(comment))
                .createdAt(comment.getCreatedAt())
                .build();
    }

    private static ReplyPreview previewOf(Comment comment) {
        Comment replyTo = comment.getReplyTo();
        if (replyTo != null && !replyTo.isHeld()) {
            User author = replyTo.getAuthor();
            return new ReplyPreview(ForumMessageKind.COMMENT, replyTo.getId(), author.getName(), author.isDeleted(),
                    excerpt(replyTo.getContent()));
        }
        Discussion discussion = comment.getDiscussion();
        User author = discussion.getAuthor();
        String text = discussion.isTitled() ? discussion.getTitle() : discussion.getContent();
        return new ReplyPreview(ForumMessageKind.DISCUSSION, discussion.getId(), author.getName(), author.isDeleted(),
                excerpt(text));
    }

    private static String excerpt(String text) {
        return TextUtil.truncate(TextUtil.cleanLine(text), EXCERPT_LENGTH);
    }

    private Set<Long> likedDiscussions(List<Discussion> discussions, UserDetail viewer) {
        if (viewer == null || discussions.isEmpty()) {
            return Set.of();
        }
        return new HashSet<>(discussionLikeRepository.findLikedDiscussionIds(viewer.getId(),
                discussions.stream().map(Discussion::getId).toList()));
    }

    private Set<Long> likedComments(List<Comment> comments, UserDetail viewer) {
        if (viewer == null || comments.isEmpty()) {
            return Set.of();
        }
        return new HashSet<>(commentLikeRepository.findLikedCommentIds(viewer.getId(),
                comments.stream().map(Comment::getId).toList()));
    }
}
