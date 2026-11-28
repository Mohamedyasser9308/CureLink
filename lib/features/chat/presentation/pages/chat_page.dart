import 'package:curelink/features/chat/data/models/chat_message.dart';
import 'package:curelink/features/chat/data/services/gemini_chat_service.dart';
import 'package:curelink/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:curelink/features/chat/presentation/cubit/chat_state.dart';
import 'package:curelink/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _initialScrollScheduled = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialScrollScheduled) return;
    _initialScrollScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToLatest());
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage(BuildContext context) {
    final text = _messageController.text.trim();
    final l10n = AppLocalizations.of(context)!;
    if (text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.aiAssistantEmptyMessage)));
      return;
    }

    _messageController.clear();
    context.read<ChatCubit>().sendMessage(text);
  }

  void _scrollToLatest() {
    if (!_scrollController.hasClients) return;
    _scrollController.animateTo(
      _scrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocListener<ChatCubit, ChatState>(
      listenWhen: (previous, current) =>
          previous.messages.length != current.messages.length ||
          previous.isLoading != current.isLoading ||
          previous.error != current.error,
      listener: (_, _) {
        WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToLatest());
      },
      child: BlocBuilder<ChatCubit, ChatState>(
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(title: Text(l10n.aiAssistantTitle)),
            body: SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: state.messages.isEmpty
                        ? Center(
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(
                                  maxWidth: 420,
                                ),
                                child: Text(
                                  l10n.aiAssistantWelcome,
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),
                              ),
                            ),
                          )
                        : ListView.builder(
                            controller: _scrollController,
                            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                            itemCount:
                                state.messages.length +
                                (state.isLoading ? 1 : 0),
                            itemBuilder: (context, index) {
                              if (index == state.messages.length) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 12),
                                  child: Align(
                                    alignment: AlignmentDirectional.centerStart,
                                    child: SizedBox(
                                      width: 22,
                                      height: 22,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2.5,
                                        semanticsLabel: l10n.aiAssistantLoading,
                                      ),
                                    ),
                                  ),
                                );
                              }

                              return _MessageBubble(
                                key: ValueKey(state.messages[index].id),
                                message: state.messages[index],
                              );
                            },
                          ),
                  ),
                  if (state.error != null)
                    _ChatErrorPanel(
                      failure: state.error!,
                      onRetry: state.isLoading
                          ? null
                          : context.read<ChatCubit>().retryLastMessage,
                    ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _messageController,
                            minLines: 1,
                            maxLines: 4,
                            textInputAction: TextInputAction.send,
                            onSubmitted: state.isLoading
                                ? null
                                : (_) => _sendMessage(context),
                            decoration: InputDecoration(
                              hintText: l10n.aiAssistantInputHint,
                              border: const OutlineInputBorder(),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton.filled(
                          tooltip: l10n.aiAssistantSendTooltip,
                          onPressed: state.isLoading
                              ? null
                              : () => _sendMessage(context),
                          icon: const Icon(Icons.send_rounded),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({super.key, required this.message});

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final background = message.isFromUser
        ? colors.primary
        : colors.surfaceContainerHighest;
    final foreground = message.isFromUser ? colors.onPrimary : colors.onSurface;

    return Align(
      alignment: message.isFromUser
          ? AlignmentDirectional.centerEnd
          : AlignmentDirectional.centerStart,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.82,
        ),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(16),
        ),
        child: SelectableText(
          message.text,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: foreground),
        ),
      ),
    );
  }
}

class _ChatErrorPanel extends StatelessWidget {
  const _ChatErrorPanel({required this.failure, required this.onRetry});

  final GeminiFailure failure;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final message = switch (failure) {
      GeminiFailure.missingApiKey => l10n.aiAssistantErrorMissingKey,
      GeminiFailure.invalidApiKey => l10n.aiAssistantErrorInvalidKey,
      GeminiFailure.rateLimit => l10n.aiAssistantErrorRateLimit,
      GeminiFailure.server => l10n.aiAssistantErrorServer,
      GeminiFailure.network => l10n.aiAssistantErrorNetwork,
      GeminiFailure.timeout => l10n.aiAssistantErrorTimeout,
      GeminiFailure.invalidResponse => l10n.aiAssistantErrorInvalidResponse,
      GeminiFailure.request => l10n.aiAssistantErrorRequest,
    };

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Row(
        children: [
          Expanded(
            child: Text(
              message,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.error,
              ),
            ),
          ),
          TextButton(onPressed: onRetry, child: Text(l10n.aiAssistantRetry)),
        ],
      ),
    );
  }
}
