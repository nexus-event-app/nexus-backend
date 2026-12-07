package com.nexus.backend.dto.request;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.Map;

@Getter
@Setter
@NoArgsConstructor
public class GameResultRequest {

    @NotBlank(message = "{error.game.unknownLevel}")
    @Pattern(regexp = "[a-z]+(-[a-z]+)?", message = "{error.game.unknownLevel}")
    private String levelId;

    @NotBlank(message = "{error.game.unknownLevel}")
    @Pattern(regexp = "es|ca|en", message = "{error.game.unknownLevel}")
    private String language;

    @NotNull(message = "{error.game.invalidAnswers}")
    @Size(max = 27, message = "{error.game.invalidAnswers}")
    private Map<@Size(min = 1, max = 1, message = "{error.game.invalidAnswers}") String,
            @Size(max = 100, message = "{error.game.invalidAnswers}") String> answers;
}
