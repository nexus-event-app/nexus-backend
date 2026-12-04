package com.nexus.backend.enums;

public enum DiscussionCategory {
    AYUDA_TECNICA,
    RECURSOS,
    EXPERIENCIAS,
    NETWORKING,
    GENERAL,
    PRESENTACIONES,
    PROYECTOS,
    PORTFOLIO;

    public boolean isShowcase() {
        return this == PROYECTOS || this == PORTFOLIO;
    }
}