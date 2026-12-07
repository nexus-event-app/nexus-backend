package com.nexus.backend.entity;

import jakarta.persistence.EmbeddedId;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "game_achievements")
@Getter
@NoArgsConstructor
@AllArgsConstructor
public class GameAchievement {

    @EmbeddedId
    private GameAchievementId id;
}
