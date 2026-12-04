package com.nexus.backend.dto.request;

import com.nexus.backend.enums.DiscussionCategory;
import com.nexus.backend.enums.ForumMessageKind;
import com.nexus.backend.util.TextUtil;
import jakarta.validation.constraints.AssertTrue;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
public class PostForumMessageRequest {

    private static final String LINK_PATTERN = "^https://[^\\s/]+\\.[^\\s/]+(/\\S*)?$";

    @NotNull(message = "{validation.category.required}")
    private DiscussionCategory category;

    @NotBlank(message = "{validation.content.required}")
    @Size(max = 5000, message = "{validation.forum.message.size}")
    private String content;

    @Size(max = 500)
    @Pattern(regexp = LINK_PATTERN, message = "{validation.discussion.link.pattern}")
    private String demoUrl;

    @Size(max = 500)
    @Pattern(regexp = LINK_PATTERN, message = "{validation.discussion.link.pattern}")
    private String repoUrl;

    private ForumMessageKind replyToKind;

    private Long replyToId;

    public void setContent(String content) {
        this.content = TextUtil.clean(content);
    }

    public void setDemoUrl(String demoUrl) {
        this.demoUrl = TextUtil.optionalLine(demoUrl);
    }

    public void setRepoUrl(String repoUrl) {
        this.repoUrl = TextUtil.optionalLine(repoUrl);
    }

    @AssertTrue(message = "{validation.forum.reply.incomplete}")
    public boolean isReplyComplete() {
        return (replyToKind == null) == (replyToId == null);
    }

    public boolean isReply() {
        return replyToKind != null && replyToId != null;
    }
}
