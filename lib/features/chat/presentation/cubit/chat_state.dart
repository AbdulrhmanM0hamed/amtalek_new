import '../../../../core/errors/api_exception.dart';
import '../../data/models/chat_models.dart';

/// Chat Contacts States
abstract class ChatContactsState {}

class ChatContactsInitial extends ChatContactsState {}

class ChatContactsLoading extends ChatContactsState {}

class ChatContactsLoaded extends ChatContactsState {
  final List<ChatContact> contacts;
  final bool isRefreshing;

  ChatContactsLoaded(this.contacts, {this.isRefreshing = false});

  ChatContactsLoaded copyWith({
    List<ChatContact>? contacts,
    bool? isRefreshing,
  }) {
    return ChatContactsLoaded(
      contacts ?? this.contacts,
      isRefreshing: isRefreshing ?? this.isRefreshing,
    );
  }
}

class ChatContactsError extends ChatContactsState {
  final ApiException exception;

  ChatContactsError(this.exception);
}

/// Chat Messages States
abstract class ChatMessagesState {}

class ChatMessagesInitial extends ChatMessagesState {}

class ChatMessagesLoading extends ChatMessagesState {}

class ChatMessagesLoaded extends ChatMessagesState {
  final List<ChatMessage> messages;
  final List<PendingMessage> pendingMessages;
  final ChatMeta? meta;
  final bool isLoadingMore;

  ChatMessagesLoaded({
    required this.messages,
    this.pendingMessages = const [],
    this.meta,
    this.isLoadingMore = false,
  });

  bool get hasMorePages => meta?.hasMorePages ?? false;

  /// Get all messages including pending ones
  List<dynamic> get allMessages {
    final List<dynamic> all = [...messages];
    // Add pending messages at the end (newest)
    all.addAll(pendingMessages);
    return all;
  }

  ChatMessagesLoaded copyWith({
    List<ChatMessage>? messages,
    List<PendingMessage>? pendingMessages,
    ChatMeta? meta,
    bool? isLoadingMore,
  }) {
    return ChatMessagesLoaded(
      messages: messages ?? this.messages,
      pendingMessages: pendingMessages ?? this.pendingMessages,
      meta: meta ?? this.meta,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

class ChatMessagesError extends ChatMessagesState {
  final ApiException exception;

  ChatMessagesError(this.exception);
}

class ChatMessageSendError extends ChatMessagesState {
  final String message;
  final String localId;

  ChatMessageSendError(this.message, this.localId);
}

/// Pending message model for optimistic UI
class PendingMessage {
  final String localId;
  final String content;
  final DateTime createdAt;
  final PendingStatus status;

  const PendingMessage({
    required this.localId,
    required this.content,
    required this.createdAt,
    this.status = PendingStatus.sending,
  });

  PendingMessage copyWith({PendingStatus? status}) {
    return PendingMessage(
      localId: localId,
      content: content,
      createdAt: createdAt,
      status: status ?? this.status,
    );
  }
}

enum PendingStatus { sending, sent, failed }

/// Convert to Lead States
abstract class ConvertLeadState {}

class ConvertLeadInitial extends ConvertLeadState {}

class ConvertLeadLoading extends ConvertLeadState {}

class ConvertLeadSuccess extends ConvertLeadState {
  final int? userId;

  ConvertLeadSuccess(this.userId);
}

class ConvertLeadError extends ConvertLeadState {
  final String message;

  ConvertLeadError(this.message);
}

/// Unread Count State
class UnreadCountState {
  final int count;
  final bool isLoading;

  const UnreadCountState({
    this.count = 0,
    this.isLoading = false,
  });

  UnreadCountState copyWith({int? count, bool? isLoading}) {
    return UnreadCountState(
      count: count ?? this.count,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
