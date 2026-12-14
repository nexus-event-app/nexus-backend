package com.nexus.backend.service.impl;

import com.nexus.backend.dto.request.CreateNewsRequest;
import com.nexus.backend.dto.request.UpdateNewsRequest;
import com.nexus.backend.dto.response.NewsResponse;
import com.nexus.backend.dto.response.PageResponse;
import com.nexus.backend.entity.ImportExclusion;
import com.nexus.backend.entity.News;
import com.nexus.backend.enums.NewsCategory;
import com.nexus.backend.exception.ResourceNotFoundException;
import com.nexus.backend.importer.ArticleImageFinder;
import com.nexus.backend.mapper.NewsMapper;
import com.nexus.backend.repository.ImportExclusionRepository;
import com.nexus.backend.repository.NewsRepository;
import com.nexus.backend.repository.spec.NewsSpecifications;
import com.nexus.backend.service.NewsService;
import com.nexus.backend.util.ContentLanguage;
import com.nexus.backend.util.Pagination;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;

@Slf4j
@Service
@RequiredArgsConstructor
public class NewsServiceImpl implements NewsService {

    private static final String NOT_FOUND_MESSAGE = "error.news.notFound";
    static final int KEEP_UNPUBLISHED_DAYS = 21;

    private final NewsRepository newsRepository;
    private final ImportExclusionRepository importExclusionRepository;
    private final NewsMapper newsMapper;
    private final ArticleImageFinder articleImageFinder;

    @Override
    @Transactional(readOnly = true)
    public PageResponse<NewsResponse> getPublicNews(NewsCategory category, String text, String language, int page,
                                                    int size) {
        Page<News> result = newsRepository.findAll(
                NewsSpecifications.isActive()
                        .and(NewsSpecifications.filter(category, text))
                        .and(NewsSpecifications.inLanguage(ContentLanguage.orNull(language))),
                Pagination.newestFirst(page, size));
        return PageResponse.from(result.map(newsMapper::toResponse));
    }

    @Override
    @Transactional(readOnly = true)
    public List<NewsCategory> getPublishedCategories(String language) {
        return newsRepository.findPublishedCategories(ContentLanguage.orNull(language)).stream().sorted().toList();
    }

    @Override
    @Transactional(readOnly = true)
    public List<NewsResponse> getLatestNews(int limit) {
        return newsRepository.findAll(
                        NewsSpecifications.isActive().and(NewsSpecifications.inLanguage(ContentLanguage.SPANISH)),
                        Pagination.latest(limit))
                .getContent().stream()
                .map(newsMapper::toResponse)
                .toList();
    }

    @Override
    @Transactional(readOnly = true)
    public NewsResponse getPublicNewsById(Long id) {
        News news = findById(id);
        if (!news.isVisible()) {
            throw new ResourceNotFoundException(NOT_FOUND_MESSAGE);
        }
        return newsMapper.toResponse(news);
    }

    @Override
    @Transactional(readOnly = true)
    public PageResponse<NewsResponse> getAllNews(NewsCategory category, String text, int page, int size) {
        Page<News> result = newsRepository.findAll(NewsSpecifications.filter(category, text),
                Pagination.newestFirst(page, size));
        return PageResponse.from(result.map(newsMapper::toResponse));
    }

    @Override
    @Transactional
    public NewsResponse createNews(CreateNewsRequest request) {
        News news = newsMapper.toEntity(request);
        fillImageFromSource(news);
        return newsMapper.toResponse(newsRepository.save(news));
    }

    @Override
    @Transactional
    public NewsResponse updateNews(Long id, UpdateNewsRequest request) {
        News news = findById(id);
        newsMapper.updateEntity(news, request);
        fillImageFromSource(news);
        return newsMapper.toResponse(newsRepository.save(news));
    }

    private void fillImageFromSource(News news) {
        if ((news.getImageUrl() == null || news.getImageUrl().isBlank()) && news.getSourceUrl() != null) {
            news.setImageUrl(articleImageFinder.find(news.getSourceUrl()).orElse(null));
        }
    }

    @Override
    @Transactional
    public void deleteNews(Long id) {
        News news = findById(id);
        importExclusionRepository.excludeIfImported(news.getExternalId());
        newsRepository.delete(news);
    }

    @Scheduled(cron = "${app.news.cleanup-cron:0 50 4 * * *}")
    @Transactional
    public void deleteOldUnpublishedNews() {
        LocalDateTime before = LocalDateTime.now().minusDays(KEEP_UNPUBLISHED_DAYS);
        List<ImportExclusion> exclusions = newsRepository.findUnpublishedExternalIdsCreatedBefore(before).stream()
                .map(ImportExclusion::new)
                .toList();
        importExclusionRepository.saveAll(exclusions);
        int deleted = newsRepository.deleteUnpublishedCreatedBefore(before);
        if (deleted > 0) {
            log.info("Borradas {} noticias sin publicar de hace más de {} días", deleted, KEEP_UNPUBLISHED_DAYS);
        }
    }

    private News findById(Long id) {
        return newsRepository.findById(id).orElseThrow(() -> new ResourceNotFoundException(NOT_FOUND_MESSAGE));
    }
}
