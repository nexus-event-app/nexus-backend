package com.nexus.backend.repository;

import com.nexus.backend.entity.GameAchievement;
import com.nexus.backend.entity.GameAchievementId;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface GameAchievementRepository extends JpaRepository<GameAchievement, GameAchievementId> {

    @Query("select a.id.levelId from GameAchievement a where a.id.userId = :userId order by a.id.levelId")
    List<String> findLevelIdsByUserId(@Param("userId") Long userId);

    @Modifying
    @Query("delete from GameAchievement a where a.id.userId = :userId")
    void deleteAllByUserId(@Param("userId") Long userId);
}
