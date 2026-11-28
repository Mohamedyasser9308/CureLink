import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/chat_message.dart';
import '../../data/services/gemini_chat_service.dart';
import 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit(this._service) : super(const ChatState());

  final GeminiChatService _service;
  int _sessionGeneration = 0;

  Future<void> sendMessage(String input) async {
    final text = input.trim();
    if (text.isEmpty || state.isLoading) return;

    final userMessage = ChatMessage(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      role: ChatMessageRole.user,
      text: text,
    );
    final history = List<ChatMessage>.unmodifiable([
      ...state.messages,
      userMessage,
    ]);
    final generation = _sessionGeneration;

    emit(state.copyWith(messages: history, isLoading: true, clearError: true));
    await _requestReply(history, generation);
  }

  Future<void> retryLastMessage() async {
    if (state.isLoading || state.error == null || state.messages.isEmpty) {
      return;
    }
    if (!state.messages.last.isFromUser) return;

    final generation = _sessionGeneration;
    final history = state.messages;
    emit(state.copyWith(isLoading: true, clearError: true));
    await _requestReply(history, generation);
  }

  void clearConversation() {
    _sessionGeneration++;
    emit(const ChatState());
  }

  Future<void> _requestReply(List<ChatMessage> history, int generation) async {
    try {
      final reply = await _service.generateReply(history);
      if (isClosed || generation != _sessionGeneration) return;

      final response = ChatMessage(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        role: ChatMessageRole.assistant,
        text: reply,
      );
      emit(
        state.copyWith(
          messages: List<ChatMessage>.unmodifiable([...history, response]),
          isLoading: false,
          clearError: true,
        ),
      );
    } on GeminiServiceException catch (error) {
      if (isClosed || generation != _sessionGeneration) return;
      emit(state.copyWith(isLoading: false, error: error.failure));
    } catch (_) {
      if (isClosed || generation != _sessionGeneration) return;
      emit(state.copyWith(isLoading: false, error: GeminiFailure.request));
    }
  }

  @override
  Future<void> close() {
    _service.close();
    return super.close();
  }
}
