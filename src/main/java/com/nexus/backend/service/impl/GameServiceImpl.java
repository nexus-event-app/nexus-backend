package com.nexus.backend.service.impl;

import com.nexus.backend.dto.request.GameResultRequest;
import com.nexus.backend.dto.response.GameResultResponse;
import com.nexus.backend.entity.GameAchievement;
import com.nexus.backend.entity.GameAchievementId;
import com.nexus.backend.exception.BadRequestException;
import com.nexus.backend.game.GameAnswerKey;
import com.nexus.backend.game.GamePublication;
import com.nexus.backend.repository.GameAchievementRepository;
import com.nexus.backend.repository.UserRepository;
import com.nexus.backend.security.UserDetail;
import com.nexus.backend.service.GameService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Map;

@Service
@RequiredArgsConstructor
public class GameServiceImpl implements GameService {

    private static final String CORRECT = "correct";
    private static final String WRONG = "wrong";
    private static final String BLANK = "blank";

    private final GameAnswerKey answerKey;
    private final GamePublication publication;
    private final GameAchievementRepository achievementRepository;
    private final UserRepository userRepository;

    @Override
    @Transactional
    public GameResultResponse grade(GameResultRequest request, UserDetail actor) {
        Map<String, GameAnswerKey.Answer> key = answerKey.answersFor(request.getLevelId(), request.getLanguage())
                .filter(answers -> publication.isPublished(request.getLevelId()))
                .orElseThrow(() -> new BadRequestException("error.game.unknownLevel"));
        Map<String, String> given = request.getAnswers();
        List<GameResultResponse.Letter> letters = key.entrySet().stream()
                .map(entry -> letter(entry.getKey(), entry.getValue(), given.get(entry.getKey())))
                .toList();
        int correct = (int) letters.stream().filter(letter -> CORRECT.equals(letter.verdict())).count();
        int needed = GameAnswerKey.neededToPass(letters.size());
        boolean passed = correct >= needed;
        boolean saved = passed && actor != null && GameAnswerKey.awardsBadge(request.getLevelId())
                && save(actor, request.getLevelId());
        return new GameResultResponse(correct, letters.size(), needed, passed, saved, letters);
    }

    private boolean save(UserDetail actor, String levelId) {
        Long userId = userRepository.getSessionUser(actor.getId()).getId();
        GameAchievementId id = new GameAchievementId(userId, levelId);
        if (!achievementRepository.existsById(id)) {
            achievementRepository.save(new GameAchievement(id));
        }
        return true;
    }

    private static GameResultResponse.Letter letter(String letter, GameAnswerKey.Answer answer, String text) {
        String verdict = verdict(answer, text);
        return new GameResultResponse.Letter(letter, verdict, CORRECT.equals(verdict) ? null : answer.solution());
    }

    private static String verdict(GameAnswerKey.Answer answer, String text) {
        String normalized = GameAnswerKey.normalize(text);
        if (normalized.isEmpty()) {
            return BLANK;
        }
        return answer.answers().contains(normalized) ? CORRECT : WRONG;
    }
}
