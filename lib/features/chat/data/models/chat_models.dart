/// Chat Contact Model - represents a chat conversation in the list
class ChatContact {
  final int leadId;
  final String personPosition; // 'user' or 'guest'
  final String leadStatus; // 'yes' or 'no'
  final int? userId;
  final String userName;
  final String? userImage;
  final int unreadCount;
  final String? messageContent;
  final String? propertySlug;
  final int? propertyId;
  final String? phone;

  const ChatContact({
    required this.leadId,
    required this.personPosition,
    required this.leadStatus,
    this.userId,
    required this.userName,
    this.userImage,
    required this.unreadCount,
    this.messageContent,
    this.propertySlug,
    this.propertyId,
    this.phone,
  });

  factory ChatContact.fromJson(Map<String, dynamic> json) {
    return ChatContact(
      leadId: json['lead_id'] ?? 0,
      personPosition: json['person_position'] ?? 'user',
      leadStatus: json['lead_status'] ?? 'no',
      userId: json['user_id'] is int ? json['user_id'] : null,
      userName: json['user_name'] ?? '',
      userImage: json['user_image'],
      unreadCount: json['unread_count'] ?? 0,
      messageContent: json['message_content'],
      propertySlug: json['property_slug'],
      propertyId: json['property_id'],
      phone: json['phone'],
    );
  }

  bool get isGuest => personPosition == 'guest';
  /// Chat is locked when:
  /// - For users (not guest): leadStatus != 'yes'
  /// - For guests with leadStatus == 'no': also locked (needs lead to be sent)
  bool get isLocked => leadStatus != 'yes';
  bool get canReply => !isGuest && userId != null && !isLocked;
  bool get hasPropertyLink => propertyId != null && propertySlug != null && propertySlug!.isNotEmpty;
}

/// Chat Contacts Response
class ChatContactsResponse {
  final int status;
  final String message;
  final List<ChatContact> contacts;

  const ChatContactsResponse({
    required this.status,
    required this.message,
    required this.contacts,
  });

  factory ChatContactsResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'] ?? {};
    final dataList = data['data'] as List<dynamic>? ?? [];
    
    return ChatContactsResponse(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      contacts: dataList.map((e) => ChatContact.fromJson(e)).toList(),
    );
  }
}

/// Chat Message Sender/Receiver
class ChatPerson {
  final int id;
  final String firstName;
  final String lastName;
  final String profileImage;

  const ChatPerson({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.profileImage,
  });

  factory ChatPerson.fromJson(Map<String, dynamic> json) {
    return ChatPerson(
      id: json['id'] ?? 0,
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      profileImage: json['profile_image'] ?? '',
    );
  }

  String get fullName => '$firstName $lastName'.trim();
}

/// Chat Message Model
class ChatMessage {
  final int id;
  final int leadId;
  final String messageContent;
  final String? propertySlug;
  final int? propertyId;
  final String messageSeen; // 'yes' or 'no'
  final String createdAt;
  final String updatedAt;
  final String messageDirection; // 'sender' or 'reciever'
  final ChatPerson sender;
  final ChatPerson receiver;

  const ChatMessage({
    required this.id,
    required this.leadId,
    required this.messageContent,
    this.propertySlug,
    this.propertyId,
    required this.messageSeen,
    required this.createdAt,
    required this.updatedAt,
    required this.messageDirection,
    required this.sender,
    required this.receiver,
  });

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      id: json['id'] ?? 0,
      leadId: json['lead_id'] ?? 0,
      messageContent: json['message_content'] ?? '',
      propertySlug: json['property_slug'],
      propertyId: json['property_id'],
      messageSeen: json['message_seen'] ?? 'no',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      messageDirection: json['message_direction'] ?? 'reciever',
      sender: ChatPerson.fromJson(json['sender'] ?? {}),
      receiver: ChatPerson.fromJson(json['reciever'] ?? {}),
    );
  }

  /// message_direction from API:
  /// "sender" = current user sent this message
  /// "reciever" = current user received this message
  bool get isSentByMe => messageDirection == 'sender';
  bool get isSeen => messageSeen == 'yes';
  bool get hasPropertyLink => propertyId != null && propertySlug != null && propertySlug!.isNotEmpty;
  
  DateTime? get dateTime {
    try {
      return DateTime.parse(createdAt);
    } catch (_) {
      return null;
    }
  }
}

/// Chat Messages Response with pagination
class ChatMessagesResponse {
  final int status;
  final String message;
  final List<ChatMessage> messages;
  final ChatMeta? meta;

  const ChatMessagesResponse({
    required this.status,
    required this.message,
    required this.messages,
    this.meta,
  });

  factory ChatMessagesResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'] ?? {};
    final dataList = data['data'] as List<dynamic>? ?? [];
    
    return ChatMessagesResponse(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      messages: dataList.map((e) => ChatMessage.fromJson(e)).toList(),
      meta: data['meta'] != null ? ChatMeta.fromJson(data['meta']) : null,
    );
  }
}

/// Pagination meta
class ChatMeta {
  final int currentPage;
  final int lastPage;
  final int total;
  final int perPage;

  const ChatMeta({
    required this.currentPage,
    required this.lastPage,
    required this.total,
    required this.perPage,
  });

  factory ChatMeta.fromJson(Map<String, dynamic> json) {
    return ChatMeta(
      currentPage: json['current_page'] ?? 1,
      lastPage: json['last_page'] ?? 1,
      total: json['total'] ?? 0,
      perPage: json['per_page'] ?? 20,
    );
  }

  bool get hasMorePages => currentPage < lastPage;
}

/// Unread count response
class UnreadCountResponse {
  final int status;
  final String message;
  final int notSeenMessages;

  const UnreadCountResponse({
    required this.status,
    required this.message,
    required this.notSeenMessages,
  });

  factory UnreadCountResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'] ?? {};
    return UnreadCountResponse(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      notSeenMessages: data['not_seen_messages'] ?? 0,
    );
  }
}

/// Convert to lead response
class ConvertToLeadResponse {
  final int status;
  final String message;
  final int? userId;

  const ConvertToLeadResponse({
    required this.status,
    required this.message,
    this.userId,
  });

  factory ConvertToLeadResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'] ?? {};
    return ConvertToLeadResponse(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      userId: data['user_id'],
    );
  }
}
