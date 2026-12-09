import 'package:dio/dio.dart';

import '../dto/notice_dto.dart';

/// Thin typed wrapper over the HTTP calls. Knows URLs and JSON, nothing else.
class NoticeApi {
  const NoticeApi(this._dio);

  final Dio _dio;

  Future<NoticesResponseDto> getNotices({bool unreadOnly = false}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/notices',
      queryParameters: unreadOnly ? {'filter': 'unread'} : null,
    );
    return NoticesResponseDto.fromJson(response.data!);
  }

  Future<ReadStateResponseDto> markRead(String id) =>
      _post('/notices/$id/read', ReadStateResponseDto.fromJson);

  Future<ReadStateResponseDto> markUnread(String id) =>
      _post('/notices/$id/unread', ReadStateResponseDto.fromJson);

  Future<MarkAllReadResponseDto> markAllRead() =>
      _post('/notices/read-all', MarkAllReadResponseDto.fromJson);

  Future<T> _post<T>(
    String path,
    T Function(Map<String, dynamic>) parse,
  ) async {
    final response = await _dio.post<Map<String, dynamic>>(path);
    return parse(response.data!);
  }
}
