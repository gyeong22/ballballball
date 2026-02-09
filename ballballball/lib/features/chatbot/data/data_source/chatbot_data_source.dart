import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/dio_provider.dart';

part 'chatbot_data_source.g.dart';

/// 챗봇 메시지 응답 DTO
class ChatbotMessageDto {
  final int messageId;
  final int senderId;
  final String content;
  final String type;
  final DateTime createdAt;

  ChatbotMessageDto({
    required this.messageId,
    required this.senderId,
    required this.content,
    required this.type,
    required this.createdAt,
  });

  factory ChatbotMessageDto.fromJson(Map<String, dynamic> json) {
    return ChatbotMessageDto(
      messageId: json['messageId'] as int,
      senderId: json['senderId'] as int,
      content: json['content'] as String? ?? '',
      type: json['type'] as String? ?? 'TEXT',
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}

/// 챗봇 Data Source
class ChatbotDataSource {
  final Dio _dio;

  ChatbotDataSource(this._dio);

  /// 챗봇 채팅방 ID 조회 또는 생성
  /// [botName] - 봇 이름 (뽈뽈이, dohyun 등). null이면 기본값(뽈뽈이)
  Future<int> getChatbotRoomId({String? botName}) async {
    final response = await _dio.get(
      '/api/v1/chatbot/room',
      queryParameters: botName != null ? {'bot': botName} : null,
    );
    final data = response.data['data'];

    if (data is int) {
      return data;
    } else if (data is Map<String, dynamic>) {
      return data['roomId'] as int;
    } else {
      throw Exception('Unexpected response format for chatbot room');
    }
  }

  /// 챗봇 채팅방 메시지 목록 조회
  Future<List<ChatbotMessageDto>> getMessages({
    required int roomId,
    int? cursor,
    int size = 50,
  }) async {
    final queryParams = <String, dynamic>{
      'size': size,
    };
    if (cursor != null) {
      queryParams['cursorId'] = cursor;
    }

    final response = await _dio.get(
      '/api/v1/chat/rooms/$roomId/messages',
      queryParameters: queryParams,
    );

    print('🔍 [ChatbotDataSource] API Response: ${response.data}');

    final data = response.data['data'];
    if (data == null) {
      print('🔍 [ChatbotDataSource] data is null');
      return [];
    }

    final items = data['items'] as List<dynamic>? ?? [];
    return items
        .map((item) => ChatbotMessageDto.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}

@Riverpod(keepAlive: true)
ChatbotDataSource chatbotDataSource(ChatbotDataSourceRef ref) {
  final dio = ref.read(dioProvider);
  return ChatbotDataSource(dio);
}
