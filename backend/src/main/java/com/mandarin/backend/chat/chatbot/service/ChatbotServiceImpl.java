package com.mandarin.backend.chat.chatbot.service;

import com.mandarin.backend.chat.entity.ChatRoom;
import com.mandarin.backend.chat.entity.ChatRoomMember;
import com.mandarin.backend.chat.entity.ChatRoomMemberStatus;
import com.mandarin.backend.chat.repository.ChatRoomMemberRepository;
import com.mandarin.backend.chat.repository.ChatRoomRepository;
import com.mandarin.backend.user.entity.User;
import com.mandarin.backend.user.repository.UserRepository;
import org.springframework.stereotype.Service;

@Service
public class ChatbotServiceImpl implements ChatbotService {
    private static final String BOT_NICKNAME= "뽈뽈이";

    private final ChatRoomRepository chatRoomRepository;
    private final ChatRoomMemberRepository chatRoomMemberRepository;
    private final UserRepository userRepository;

    public ChatbotServiceImpl(ChatRoomRepository chatRoomRepository,
                              ChatRoomMemberRepository chatRoomMemberRepository,
                              UserRepository userRepository) {
        this.chatRoomRepository = chatRoomRepository;
        this.chatRoomMemberRepository = chatRoomMemberRepository;
        this.userRepository = userRepository;
    }

    @Override
    public Long getOrCreateRoomId(Long userId) {
        // 기존 챗봇방 유무 확인
        return chatRoomRepository.findChatbotRoomIdByUserId(userId)
                .orElseGet(()->createChatbotRoom(userId));

    }

    // 없으면 새로 만들기
    private Long createChatbotRoom(Long userId) {
        User bot = userRepository.findByNickname(BOT_NICKNAME)
                .orElseThrow(()-> new IllegalStateException("챗봇 유저(뽈뽈이)가 DB에 없습니다."));

        Long botUserId = bot.getUserId();

        // room 생성
        ChatRoom room = ChatRoom.createForChatbot();
        chatRoomRepository.save(room);

        // 나+뽈뽈이 멤버 추가
        ChatRoomMember me = ChatRoomMember.host(room.getId(), userId);
        chatRoomMemberRepository.save(me);

        ChatRoomMember botMember = ChatRoomMember.guest(room.getId(), botUserId);
        if(botMember.getStatus() != ChatRoomMemberStatus.APPROVED) {
            botMember.approve();
        }
        chatRoomMemberRepository.save(botMember);

        return room.getId();
    }


}
