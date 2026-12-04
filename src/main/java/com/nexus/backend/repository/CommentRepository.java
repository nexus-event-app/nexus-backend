package com.nexus.backend.repository;

import com.nexus.backend.entity.Comment;
import com.nexus.backend.enums.DiscussionCategory;
import com.nexus.backend.repository.projection.DiscussionCommentCount;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.time.LocalDateTime;
import java.util.Collection;
import java.util.List;

public interface CommentRepository extends JpaRepository<Comment, Long> {

    @EntityGraph(attributePaths = "author")
    List<Comment> findByDiscussionIdOrderByCreatedAtAsc(Long discussionId);

    long countByDiscussionIdAndHeldFalse(Long discussionId);

    @Query("select c.discussion.id as discussionId, count(c) as total from Comment c "
            + "where c.discussion.id in :discussionIds and c.held = false group by c.discussion.id")
    List<DiscussionCommentCount> countByDiscussionIds(@Param("discussionIds") Collection<Long> discussionIds);

    @Modifying
    @Query("delete from Comment c where c.discussion.id = :discussionId")
    void deleteAllByDiscussionId(@Param("discussionId") Long discussionId);

    @Modifying
    @Query("update Comment c set c.likesCount = :likes where c.id = :id")
    void updateLikesCount(@Param("id") Long id, @Param("likes") int likes);

    @Query("select c from Comment c join fetch c.author join fetch c.discussion d join fetch d.author "
            + "left join fetch c.replyTo r left join fetch r.author "
            + "where d.category = :category and d.isActive = true and c.createdAt < :before "
            + "and (c.held = false or c.author.id = :viewerId) order by c.createdAt desc, c.id desc")
    List<Comment> findChannelMessages(@Param("category") DiscussionCategory category,
                                      @Param("before") LocalDateTime before,
                                      @Param("viewerId") Long viewerId,
                                      Pageable pageable);

    @Query("select c from Comment c join fetch c.author join fetch c.discussion d join fetch d.author "
            + "left join fetch c.replyTo r left join fetch r.author "
            + "where d.isActive = true and c.held = false order by c.createdAt desc, c.id desc")
    List<Comment> findLatestMessages(Pageable pageable);

    @Query("select d.category, max(c.createdAt) from Comment c join c.discussion d "
            + "where d.isActive = true and c.held = false group by d.category")
    List<Object[]> findLatestActivityByCategory();
}
