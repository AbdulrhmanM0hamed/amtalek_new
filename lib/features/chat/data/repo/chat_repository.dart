import '../../../../core/network/api_service.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_helper.dart';
import '../models/chat_models.dart';

abstract class ChatRepository {
  Future<ApiResult<ChatContactsResponse>> getChatContacts();
  Future<ApiResult<ChatMessagesResponse>> getChatContactContent({
    required int contactId,
    int page = 1,
    int perPage = 20,
  });
  Future<ApiResult<void>> sendChatMessage({
    required int userId,
    required String message,
  });
  Future<ApiResult<ConvertToLeadResponse>> convertChatToLead({
    required int leadId,
  });
  Future<ApiResult<UnreadCountResponse>> getTotalNotSeenChats();
  Future<ApiResult<void>> seeSpecificGuestChatContent({
    required int leadId,
  });
}

class ChatRepositoryImpl implements ChatRepository {
  final ApiService _apiService;

  ChatRepositoryImpl(this._apiService);

  @override
  Future<ApiResult<ChatContactsResponse>> getChatContacts() async {
    return await _apiService.safeGet<ChatContactsResponse>(
      ApiEndpoints.getChatContacts,
      fromJson: (data) => ChatContactsResponse.fromJson(data),
    );
  }

  @override
  Future<ApiResult<ChatMessagesResponse>> getChatContactContent({
    required int contactId,
    int page = 1,
    int perPage = 20,
  }) async {
    return await _apiService.safeGet<ChatMessagesResponse>(
      ApiEndpoints.getChatContactContent,
      queryParameters: {
        'contact_id': contactId,
        'page': page,
        'per_page': perPage,
      },
      fromJson: (data) => ChatMessagesResponse.fromJson(data),
    );
  }

  @override
  Future<ApiResult<void>> sendChatMessage({
    required int userId,
    required String message,
  }) async {
    return await _apiService.safePost<void>(
      ApiEndpoints.sendChatMessage,
      data: {
        'user_id': userId,
        'message': message,
      },
      fromJson: (_) {},
    );
  }

  @override
  Future<ApiResult<ConvertToLeadResponse>> convertChatToLead({
    required int leadId,
  }) async {
    return await _apiService.safePost<ConvertToLeadResponse>(
      ApiEndpoints.convertChatToLead,
      data: {'lead_id': leadId},
      fromJson: (data) => ConvertToLeadResponse.fromJson(data),
    );
  }

  @override
  Future<ApiResult<UnreadCountResponse>> getTotalNotSeenChats() async {
    return await _apiService.safePost<UnreadCountResponse>(
      ApiEndpoints.getTotalNotSeenChats,
      fromJson: (data) => UnreadCountResponse.fromJson(data),
    );
  }

  @override
  Future<ApiResult<void>> seeSpecificGuestChatContent({
    required int leadId,
  }) async {
    return await _apiService.safePost<void>(
      ApiEndpoints.seeSpecificGuestChatContent,
      data: {'lead_id': leadId},
      fromJson: (_) {},
    );
  }
}
