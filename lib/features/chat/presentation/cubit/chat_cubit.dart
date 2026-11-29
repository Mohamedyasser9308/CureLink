import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/chat_message.dart';
import '../../data/services/chat_prompt_builder.dart';
import '../../data/services/gemini_chat_service.dart';
import 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit(this._service) : super(const ChatState());

  final GeminiChatService _service;
  int _sessionGeneration = 0;
  String _appLanguageCode = 'en';
  ChatDetailLevel _detailLevel = ChatDetailLevel.short;
  List<String> _lastCardIds = const [];

  Future<void> sendMessage(
    String input, {
    String appLanguageCode = 'en',
  }) async {
    _appLanguageCode = appLanguageCode == 'ar' ? 'ar' : 'en';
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

  Future<void> retryLastMessage({String? appLanguageCode}) async {
    if (appLanguageCode != null) {
      _appLanguageCode = appLanguageCode == 'ar' ? 'ar' : 'en';
    }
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
    _lastCardIds = const [];
    emit(const ChatState());
  }

  ChatDetailLevel get detailLevel => _detailLevel;

  void setDetailLevel(ChatDetailLevel level) {
    _detailLevel = level;
  }

  Future<void> _requestReply(List<ChatMessage> history, int generation) async {
    try {
      final reply = await _service.generateReplyWithDetails(
        history,
        appLanguageCode: _appLanguageCode,
        detailLevel: _detailLevel,
        previousCardIds: _lastCardIds,
      );
      if (isClosed || generation != _sessionGeneration) return;

      final response = ChatMessage(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        role: ChatMessageRole.assistant,
        text: reply.text,
      );
      _lastCardIds = reply.selectedCardIds;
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
