package com.nexus.backend.service.impl;

import com.nexus.backend.entity.News;
import com.nexus.backend.repository.ImportExclusionRepository;
import com.nexus.backend.repository.NewsRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.test.context.ActiveProfiles;

import java.time.LocalDateTime;

import static org.assertj.core.api.Assertions.assertThat;

@SpringBootTest
@ActiveProfiles("test")
class NewsCleanupIntegrationTest {

    @Autowired
    private NewsServiceImpl newsService;
    @Autowired
    private NewsRepository newsRepository;
    @Autowired
    private ImportExclusionRepository exclusionRepository;
    @Autowired
    private JdbcTemplate jdbc;

    @BeforeEach
    void clean() {
        newsRepository.deleteAll();
    }

    @Test
    void borraSoloLasNoticiasSinPublicarDeHaceMasDeTresSemanas() {
        News viejaSinPublicar = news("Sin publicar hace un mes", false, "rss-vieja", 30);
        News recienteSinPublicar = news("Sin publicar hace dos semanas", false, "rss-reciente", 14);
        News viejaPublicada = news("Publicada hace dos meses", true, "rss-publicada", 60);
        News manualSinPublicar = news("Borrador escrito a mano", false, null, 25);

        newsService.deleteOldUnpublishedNews();

        assertThat(newsRepository.findAll()).extracting(News::getId)
                .containsExactlyInAnyOrder(recienteSinPublicar.getId(), viejaPublicada.getId());
        assertThat(newsRepository.existsById(viejaSinPublicar.getId())).isFalse();
        assertThat(newsRepository.existsById(manualSinPublicar.getId())).isFalse();
        assertThat(exclusionRepository.existsById("rss-vieja")).isTrue();
        assertThat(exclusionRepository.existsById("rss-reciente")).isFalse();
    }

    private News news(String title, boolean published, String externalId, int daysAgo) {
        News news = new News();
        news.setTitle(title);
        news.setContent(title);
        news.setIsActive(published);
        news.setExternalId(externalId);
        News saved = newsRepository.save(news);
        jdbc.update("update news set created_at = ? where id = ?", LocalDateTime.now().minusDays(daysAgo), saved.getId());
        return saved;
    }
}
