package com.mandarin.backend.chat.controller;

import com.mandarin.backend.chat.dto.*;
import com.mandarin.backend.chat.service.*;
import com.mandarin.backend.common.response.ApiResponse;
import com.mandarin.backend.security.principal.UserPrincipal;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Slf4j
@RestController
@RequiredArgsConstructor
@RequestMapping("/api/v1/chat/rooms")
public class ChatRoomController {

    private final ChatRoomService chatRoomService;
    private final ChatMessageQueryService chatMessageQueryService;
    private final ChatAuthorizationService chatAuthorizationService;
    private final ChatRoomMemberQueryService chatRoomMemberQueryService;
    private final ChatRoomQueryService chatRoomQueryService;

    /**
     * 내 채팅방 목록 조회 (커서 페이징)
     * GET /api/v1/chat/rooms?cursor=...&size=30
     */
    @GetMapping
    public ApiResponse<ChatRoomListResponse> myChatRooms(
        @AuthenticationPrincipal UserPrincipal principal,
        @RequestParam(required = false) Long cursor,
        @RequestParam(defaultValue = "30") int size
    ){

        Long userId = principal.getUserId();

        return ApiResponse.success(chatRoomService.getMyChatRooms(userId, cursor, size));
    }

    /**
     * 동행 id로 채팅방 id 조회
     */
    @GetMapping("/companion/{companionId}")
    public ApiResponse<ChatRoomIdResponse> getRoomIdByCompanionId(
            @PathVariable Long companionId,
            @AuthenticationPrincipal UserPrincipal principal
    ) {
        Long userId = principal.getUserId();

        Long roomId = chatRoomQueryService.getRoomIdByCompanionId(companionId, userId);
        return ApiResponse.success(new ChatRoomIdResponse(roomId));
    }

    /**
     * GET /api/chat/rooms/{roomId}/messages?cursorId=123&size=30
     * - cursorId 없으면 최신 size개
     * - cursorId 있으면 cursorId보다 작은 것들 size개
     */
    @GetMapping("/{roomId}/messages")
    public ApiResponse<ChatMessagePageResponse> getMessages(
            @PathVariable Long roomId,
            @AuthenticationPrincipal UserPrincipal principal,
            @RequestParam(required = false) Long cursorId,
            @RequestParam(defaultValue = "30") int size
    ) {

        Long userId = principal.getUserId();
        chatAuthorizationService.validateApprovedMember(roomId, userId);
        return ApiResponse.success(chatMessageQueryService.getMessages(roomId, userId, cursorId, size));
    }


    /**
     * 동행 채팅방 생성
     * POST /api/v1/chat/rooms/
     */
    @PostMapping("/companion")
    public ApiResponse<Long> createCompanionRoom(
            @RequestBody CompanionChatRoomCreateRequest req,
            @AuthenticationPrincipal UserPrincipal principal) {
        Long roomId = chatRoomService.createCompanionChatRoom(
                req.getCompanionId(),
                principal.getUserId()
        );
        return ApiResponse.success(roomId);
    }

    // 읽음 처리
    @PostMapping("/{roomId}/read")
    public ApiResponse<Void> readRoom(
            @PathVariable Long roomId,
            @RequestBody(required = false) ChatReadRequest req,
            @AuthenticationPrincipal UserPrincipal principal
    ) {
        Long userId = principal.getUserId();
        chatRoomService.markRead(roomId, userId, req != null ? req.getLastReadMessageId() : null);
        return ApiResponse.success(null);
    }

    /**
     * 채팅창 참여자 목록 보기
     */
    @GetMapping("/{roomId}/members")
    public ApiResponse<ChatRoomMemberListResponse> getMembers(
            @PathVariable Long roomId,
            @AuthenticationPrincipal UserPrincipal principal
    ) {
        Long userId = principal.getUserId();
        chatAuthorizationService.validateApprovedMember(roomId, userId);
        return
                ApiResponse.success(chatRoomMemberQueryService.getApprovedMembers(roomId));
    }

    /**
     * 오픈 채팅방 목록 조회
     * GET /api/v1/chat/rooms/open
     */
    @GetMapping("/open")
    public ApiResponse<List<OpenChatRoomResponse>> getOpenChatRooms() {
        return ApiResponse.success(chatRoomService.getOpenChatRooms());
    }

    /**
     * 메인 오픈 채팅방 조회 (유일한 오픈채팅방)
     * GET /api/v1/chat/rooms/open/main
     */
    @GetMapping("/open/main")
    public ApiResponse<OpenChatRoomResponse> getMainOpenChatRoom() {
        return ApiResponse.success(chatRoomService.getMainOpenChatRoom());
    }

    /**
     * 오픈 채팅방 참여
     * POST /api/v1/chat/rooms/open/{roomId}/join
     */
    @PostMapping("/open/{roomId}/join")
    public ApiResponse<Void> joinOpenChatRoom(
            @PathVariable Long roomId,
            @AuthenticationPrincipal UserPrincipal principal) {
        chatRoomService.joinOpenChatRoom(roomId, principal.getUserId());
        return ApiResponse.success(null);
    }

    /**
     * 오픈 채팅방 생성
     * POST /api/v1/chat/rooms/open
     */
    @PostMapping("/open")
    public ApiResponse<Long> createOpenChatRoom(
            @RequestBody OpenChatRoomCreateRequest req) {
        Long roomId = chatRoomService.createOpenChatRoom(
                req.getTitle(),
                req.getDescription()
        );
        return ApiResponse.success(roomId);
    }

}
