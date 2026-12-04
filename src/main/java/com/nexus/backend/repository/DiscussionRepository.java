package com.nexus.backend.repository;

import com.nexus.backend.entity.Discussion;
import com.nexus.backend.enums.DiscussionCategory;
import com.nexus.backend.repository.projection.SitemapEntry;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.time.LocalDateTime;
import java.util.List;

public interface DiscussionRepository extends JpaRepository<Discussion, Long>, JpaSpecificationExecutor<Discussion> {

    @Override
    @EntityGraph(attributePaths = "author")
    Page<Discussion> findAll(Specification<Discussion> spec, Pageable pageable);

    @Modifying
    @Query("update Discussion d set d.likesCount = :likes where d.id = :id")
    void updateLikesCount(@Param("id") Long id, @Param("likes") int likes);


    @Query("select d from Discussion d join fetch d.author where d.category = :category and d.createdAt < :before "
            + "and (d.isActive = true or (d.held = true and d.author.id = :viewerId)) order by d.createdAt desc, d.id desc")
    List<Discussion> findChannelMessages(@Param("category") DiscussionCategory category,
                                         @Param("before") LocalDateTime before,
                                         @Param("viewerId") Long viewerId,
                                         Pageable pageable);

    @Query("select d from Discussion d join fetch d.author where d.isActive = true order by d.createdAt desc, d.id desc")
    List<Discussion> findLatestMessages(Pageable pageable);

    @Query("select d.category, max(d.createdAt) from Discussion d where d.isActive = true group by d.category")
    List<Object[]> findLatestActivityByCategory();

    @Query("select d.id as id, d.title as title, d.updatedAt as lastModified "
            + "from Discussion d where d.isActive = true and d.titled = true order by d.updatedAt desc")
    List<SitemapEntry> findSitemapEntries(Pageable pageable);
}
