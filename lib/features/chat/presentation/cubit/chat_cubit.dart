import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:developer' as developer;
import 'package:uuid/uuid.dart';
import '../../data/repo/chat_repository.dart';
import '../../data/models/chat_models.dart';
import 'chat_state.dart';

/// Cubit for managing chat contacts list (singleton for caching)
class ChatContactsCubit extends Cubit<ChatContactsState> {
  final ChatRepository _repository;
  bool _hasLoaded = false;

  ChatContactsCubit(this._repository) : super(ChatContactsInitial());

  Future<void> loadContacts({bool forceRefresh = false}) async {
    // If already loaded and not forcing refresh, don't reload
    if (_hasLoaded && !forceRefresh && state is ChatContactsLoaded) {
      return;
    }

    // Show loading only on first load
    if (!_hasLoaded) {
      emit(ChatContactsLoading());
    } else if (state is ChatContactsLoaded) {
      // Show refreshing indicator while keeping data
      emit((state as ChatContactsLoaded).copyWith(isRefreshing: true));
    }

    final result = await _repository.getChatContacts();

    result.when(
      success: (response) {
        _hasLoaded = true;
        developer.log(
          '[ChatContactsCubit] Loaded ${response.contacts.length} contacts',
          name: 'ChatContactsCubit',
        );
        emit(ChatContactsLoaded(response.contacts));
      },
      failure: (exception) {
        developer.log(
          '[ChatContactsCubit] Error: ${exception.message}',
          name: 'ChatContactsCubit',
        );
        // If we had data, keep it and just log error
        if (state is ChatContactsLoaded) {
          emit((state as ChatContactsLoaded).copyWith(isRefreshing: false));
        } else {
          emit(ChatContactsError(exception));
        }
      },
    );
  }

  void refresh() => loadContacts(forceRefresh: true);

  /// Silent refresh in background
  Future<void> silentRefresh() async {
    if (state is! ChatContactsLoaded) return;
    
    final result = await _repository.getChatContacts();
    result.when(
      success: (response) {
        emit(ChatContactsLoaded(response.contacts));
      },
      failure: (_) {
        // Silently fail, keep existing data
      },
    );
  }

  /// Clear cache on logout
  void clearCache() {
    _hasLoaded = false;
    emit(ChatContactsInitial());
  }
}

/// Cubit for managing chat messages with optimistic UI
class ChatMessagesCubit extends Cubit<ChatMessagesState> {
  final ChatRepository _repository;
  final _uuid = const Uuid();
  int? _currentContactId;
  int _currentPage = 1;
  bool _isLoadingMore = false;
  List<ChatMessage> _allMessages = [];
  List<PendingMessage> _pendingMessages = [];

  ChatMessagesCubit(this._repository) : super(ChatMessagesInitial());

  Future<void> loadMessages({
    required int contactId,
    bool refresh = false,
  }) async {
    if (refresh || _currentContactId != contactId) {
      _currentContactId = contactId;
      _currentPage = 1;
      _allMessages = [];
      _pendingMessages = [];
      emit(ChatMessagesLoading());
    }

    final result = await _repository.getChatContactContent(
      contactId: contactId,
      page: _currentPage,
    );

    result.when(
      success: (response) {
        if (_currentPage == 1) {
          _allMessages = response.messages;
        } else {
          _allMessages = [..._allMessages, ...response.messages];
        }
        
        developer.log(
          '[ChatMessagesCubit] Loaded ${response.messages.length} messages (page $_currentPage)',
          name: 'ChatMessagesCubit',
        );
        
        emit(ChatMessagesLoaded(
          messages: _allMessages,
          pendingMessages: _pendingMessages,
          meta: response.meta,
        ));
        _isLoadingMore = false;
      },
      failure: (exception) {
        developer.log(
          '[ChatMessagesCubit] Error: ${exception.message}',
          name: 'ChatMessagesCubit',
        );
        _isLoadingMore = false;
        emit(ChatMessagesError(exception));
      },
    );
  }

  Future<void> loadMoreMessages() async {
    final currentState = state;
    if (currentState is! ChatMessagesLoaded) return;
    if (!currentState.hasMorePages) return;
    if (_isLoadingMore) return;
    if (_currentContactId == null) return;

    _isLoadingMore = true;
    _currentPage++;
    
    emit(currentState.copyWith(isLoadingMore: true));
    
    await loadMessages(contactId: _currentContactId!);
  }

  /// Send message with optimistic UI
  Future<void> sendMessage({
    required int userId,
    required String message,
  }) async {
    final currentState = state;
    if (currentState is! ChatMessagesLoaded) return;

    // Create pending message with unique ID
    final localId = _uuid.v4();
    final pendingMessage = PendingMessage(
      localId: localId,
      content: message,
      createdAt: DateTime.now(),
      status: PendingStatus.sending,
    );

    // Add to pending list immediately (optimistic)
    _pendingMessages = [..._pendingMessages, pendingMessage];
    emit(currentState.copyWith(pendingMessages: _pendingMessages));

    // Send API request silently
    final result = await _repository.sendChatMessage(
      userId: userId,
      message: message,
    );

    result.when(
      success: (_) {
        developer.log(
          '[ChatMessagesCubit] Message sent successfully',
          name: 'ChatMessagesCubit',
        );
        
        // Update pending message status to sent
        _pendingMessages = _pendingMessages.map((m) {
          if (m.localId == localId) {
            return m.copyWith(status: PendingStatus.sent);
          }
          return m;
        }).toList();

        // Emit updated state
        if (state is ChatMessagesLoaded) {
          emit((state as ChatMessagesLoaded).copyWith(
            pendingMessages: _pendingMessages,
          ));
        }

        // Refresh messages silently after short delay to get server response
        Future.delayed(const Duration(milliseconds: 500), () {
          _silentRefresh();
        });
      },
      failure: (exception) {
        developer.log(
          '[ChatMessagesCubit] Send error: ${exception.message}',
          name: 'ChatMessagesCubit',
        );
        
        // Mark message as failed
        _pendingMessages = _pendingMessages.map((m) {
          if (m.localId == localId) {
            return m.copyWith(status: PendingStatus.failed);
          }
          return m;
        }).toList();

        if (state is ChatMessagesLoaded) {
          emit((state as ChatMessagesLoaded).copyWith(
            pendingMessages: _pendingMessages,
          ));
        }

        emit(ChatMessageSendError(exception.message, localId));
      },
    );
  }

  /// Silent refresh to sync with server
  Future<void> _silentRefresh() async {
    if (_currentContactId == null) return;
    
    final result = await _repository.getChatContactContent(
      contactId: _currentContactId!,
      page: 1,
    );

    result.when(
      success: (response) {
        _allMessages = response.messages;
        // Remove sent pending messages that are now in server response
        _pendingMessages = _pendingMessages.where((p) => 
          p.status == PendingStatus.sending || p.status == PendingStatus.failed
        ).toList();
        
        if (state is ChatMessagesLoaded) {
          emit(ChatMessagesLoaded(
            messages: _allMessages,
            pendingMessages: _pendingMessages,
            meta: response.meta,
          ));
        }
      },
      failure: (_) {
        // Silently fail
      },
    );
  }

  /// Retry failed message
  void retryMessage(String localId) {
    final pending = _pendingMessages.firstWhere(
      (m) => m.localId == localId,
      orElse: () => throw Exception('Message not found'),
    );
    
    if (pending.status == PendingStatus.failed && _currentContactId != null) {
      // Remove failed message
      _pendingMessages = _pendingMessages.where((m) => m.localId != localId).toList();
      
      if (state is ChatMessagesLoaded) {
        emit((state as ChatMessagesLoaded).copyWith(
          pendingMessages: _pendingMessages,
        ));
      }
      
      // Resend
      sendMessage(userId: _currentContactId!, message: pending.content);
    }
  }

  /// Remove failed message
  void removeFailedMessage(String localId) {
    _pendingMessages = _pendingMessages.where((m) => m.localId != localId).toList();
    
    if (state is ChatMessagesLoaded) {
      emit((state as ChatMessagesLoaded).copyWith(
        pendingMessages: _pendingMessages,
      ));
    }
  }

  void refresh() {
    if (_currentContactId != null) {
      loadMessages(contactId: _currentContactId!, refresh: true);
    }
  }
}

/// Cubit for converting chat to lead
class ConvertLeadCubit extends Cubit<ConvertLeadState> {
  final ChatRepository _repository;

  ConvertLeadCubit(this._repository) : super(ConvertLeadInitial());

  Future<void> convertToLead(int leadId) async {
    emit(ConvertLeadLoading());

    final result = await _repository.convertChatToLead(leadId: leadId);

    result.when(
      success: (response) {
        developer.log(
          '[ConvertLeadCubit] Converted successfully, userId: ${response.userId}',
          name: 'ConvertLeadCubit',
        );
        emit(ConvertLeadSuccess(response.userId));
      },
      failure: (exception) {
        developer.log(
          '[ConvertLeadCubit] Error: ${exception.message}',
          name: 'ConvertLeadCubit',
        );
        emit(ConvertLeadError(exception.message));
      },
    );
  }

  void reset() => emit(ConvertLeadInitial());
}

/// Cubit for unread messages count
class UnreadCountCubit extends Cubit<UnreadCountState> {
  final ChatRepository _repository;

  UnreadCountCubit(this._repository) : super(const UnreadCountState());

  Future<void> fetchUnreadCount() async {
    emit(state.copyWith(isLoading: true));

    final result = await _repository.getTotalNotSeenChats();

    result.when(
      success: (response) {
        emit(UnreadCountState(count: response.notSeenMessages));
      },
      failure: (_) {
        emit(state.copyWith(isLoading: false));
      },
    );
  }

  void updateCount(int count) {
    emit(UnreadCountState(count: count));
  }

  /// Clear on logout
  void clearCache() {
    emit(const UnreadCountState());
  }
}

/// Cubit for marking guest chat as seen
class GuestChatSeenCubit extends Cubit<bool> {
  final ChatRepository _repository;

  GuestChatSeenCubit(this._repository) : super(false);

  Future<void> markAsSeen(int leadId) async {
    final result = await _repository.seeSpecificGuestChatContent(leadId: leadId);

    result.when(
      success: (_) {
        emit(true);
      },
      failure: (_) {
        emit(false);
      },
    );
  }
}
