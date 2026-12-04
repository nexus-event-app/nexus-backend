package com.nexus.backend.controller;

import com.nexus.backend.dto.request.PostForumMessageRequest;
import com.nexus.backend.dto.response.ForumMessageResponse;
import com.nexus.backend.dto.response.ForumMessagesResponse;
import com.nexus.backend.enums.DiscussionCategory;
import com.nexus.backend.security.UserDetail;
import com.nexus.backend.service.ForumChatService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/forum")
@RequiredArgsConstructor
public class ForumController {

    private static final String DEFAULT_PAGE_SIZE = "30";
    private static final String LATEST_SIZE = "4";

    private final ForumChatService forumChatService;

    @GetMapping("/channels/{category}/messages")
    public ResponseEntity<ForumMessagesResponse> getChannelMessages(
            @PathVariable DiscussionCategory category,
            @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE_TIME) LocalDateTime before,
            @RequestParam(defaultValue = DEFAULT_PAGE_SIZE) int size,
            @AuthenticationPrincipal UserDetail principal) {
        return ResponseEntity.ok(forumChatService.getChannelMessages(category, before, size, principal));
    }

    @GetMapping("/channels/activity")
    public ResponseEntity<Map<DiscussionCategory, LocalDateTime>> getLatestActivity() {
        return ResponseEntity.ok(forumChatService.getLatestActivity());
    }

    @GetMapping("/messages/latest")
    public ResponseEntity<List<ForumMessageResponse>> getLatestMessages(
            @RequestParam(defaultValue = LATEST_SIZE) int size) {
        return ResponseEntity.ok(forumChatService.getLatestMessages(size));
    }

    @PostMapping("/messages")
    public ResponseEntity<ForumMessageResponse> postMessage(
            @Valid @RequestBody PostForumMessageRequest request,
            @AuthenticationPrincipal UserDetail principal) {
        return ResponseEntity.status(HttpStatus.CREATED).body(forumChatService.postMessage(request, principal));
    }
}
