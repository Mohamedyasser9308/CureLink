import '../../data/models/chat_message.dart';
import '../../data/services/gemini_chat_service.dart';

class ChatState {
  const ChatState({
    this.messages = const [],
    this.isLoading = false,
    this.error,
  });

  final List<ChatMessage> messages;
  final bool isLoading;
  final GeminiFailure? error;

  ChatState copyWith({
    List<ChatMessage>? messages,
    bool? isLoading,
    GeminiFailure? error,
    bool clearError = false,
  }) {
    return ChatState(
      messages: messages ?? this.messages,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : error ?? this.error,
    );
  }
}
