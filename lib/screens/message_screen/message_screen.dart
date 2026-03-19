// lib/screens/message_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_chat_types/flutter_chat_types.dart' as types;
import 'package:flutter_chat_ui/flutter_chat_ui.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/chat_controller.dart';

class MessageScreen extends StatefulWidget {
  const MessageScreen({super.key});

  @override
  State<MessageScreen> createState() => _MessageScreenState();
}

class _MessageScreenState extends State<MessageScreen> {
  final ChatController chatController = Get.put(ChatController());

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // ── Adaptive tokens ───────────────────────────────────
    final scaffoldBg = isDark ? const Color(0xFF0F1014) : Colors.white;
    final chatBg = isDark ? const Color(0xFF0A0C14) : const Color(0xFFF8F9FF);
    final sentBg = const Color(0xFF2E5BFF); // same both modes
    final receivedBg = isDark
        ? const Color(0xFF1A1D2E)
        : const Color(0xFFF2F4FF);
    final receivedText = isDark
        ? const Color(0xFFDDE2FF)
        : const Color(0xFF1A1A1A);
    final inputBg = isDark ? const Color(0xFF16181E) : Colors.white;
    final inputText = isDark
        ? const Color(0xFFEDF0FF)
        : const Color(0xFF0F0F0F);
    final inputShadow = isDark
        ? Colors.black.withOpacity(0.35)
        : Colors.black.withOpacity(0.07);
    final typingBubbleBg = isDark
        ? const Color(0xFF1A1D2E)
        : const Color(0xFFF2F4FF);
    final typingTextCol = isDark
        ? const Color(0xFFDDE2FF)
        : const Color(0xFF1A1A1A);

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: _buildAppBar(context, isDark),
      body: Obx(() {
        return Chat(
          messages: chatController.messages.toList(),
          onSendPressed: (types.PartialText message) {
            chatController.sendMessage(message.text);
          },
          user: chatController.userProfile,
          showUserAvatars: true,
          showUserNames: false,
          avatarBuilder: (author) => _buildAvatar(author, isDark),
          typingIndicatorOptions: TypingIndicatorOptions(
            typingUsers: chatController.isTyping.value
                ? [chatController.aiProfile]
                : [],
          ),
          theme: DefaultChatTheme(
            // ── Backgrounds ──────────────────────────────
            backgroundColor: chatBg,
            primaryColor: sentBg,
            secondaryColor: receivedBg,

            // ── Message text ─────────────────────────────
            sentMessageBodyTextStyle: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              height: 1.45,
            ),
            receivedMessageBodyTextStyle: TextStyle(
              color: receivedText,
              fontSize: 14,
              height: 1.45,
            ),

            // ── Bubble shape ──────────────────────────────
            messageBorderRadius: 18,
            messageInsetsHorizontal: 14,
            messageInsetsVertical: 10,

            // ── Input bar ─────────────────────────────────
            inputBackgroundColor: inputBg,
            inputTextColor: inputText,
            inputTextStyle: const TextStyle(fontSize: 14, height: 1.4),
            inputPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 14,
            ),
            inputMargin: const EdgeInsets.fromLTRB(12, 0, 12, 16),
            inputBorderRadius: const BorderRadius.all(Radius.circular(20)),
            inputContainerDecoration: BoxDecoration(
              color: inputBg,
              borderRadius: BorderRadius.circular(20),
              border: isDark
                  ? Border.all(color: const Color(0xFF252836), width: 0.75)
                  : null,
              boxShadow: [
                BoxShadow(
                  color: inputShadow,
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ],
            ),

            // ── Send button ───────────────────────────────
            sendButtonIcon: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF2E5BFF), Color(0xFF5B7FFF)],
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(
                      0xFF2E5BFF,
                    ).withOpacity(isDark ? 0.45 : 0.35),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: const Icon(
                Icons.send_rounded,
                color: Colors.white,
                size: 18,
              ),
            ),

            // ── Typing indicator ──────────────────────────
            typingIndicatorTheme: TypingIndicatorTheme(
              animatedCirclesColor: const Color(0xFF2E5BFF),
              animatedCircleSize: 5.0,
              bubbleBorder: const BorderRadius.all(Radius.circular(27.0)),
              bubbleColor: typingBubbleBg,
              countAvatarColor: const Color(0xFF2E5BFF),
              countTextColor: Colors.white,
              multipleUserTextStyle: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: typingTextCol,
              ),
            ),
          ),
        );
      }),
    );
  }

  // ── Avatar ────────────────────────────────────────────────
  Widget _buildAvatar(types.User author, bool isDark) {
    if (author.id != chatController.aiProfile.id) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: CircleAvatar(
        radius: 16,
        backgroundColor: isDark
            ? const Color(0xFF1A2040)
            : const Color(0xFFEEF2FF),
        child: const Icon(
          Icons.smart_toy_rounded,
          size: 20,
          color: Color(0xFF2E5BFF),
        ),
      ),
    );
  }

  // ── AppBar ────────────────────────────────────────────────
  PreferredSizeWidget _buildAppBar(BuildContext context, bool isDark) {
    final appBarBg = isDark ? const Color(0xFF0F1014) : Colors.white;
    final dividerCol = isDark
        ? const Color(0xFF1E2130)
        : const Color(0xFFEEEEEE);
    final nameColor = isDark
        ? const Color(0xFFEDF0FF)
        : const Color(0xFF0F0F0F);
    final actionBg = isDark ? const Color(0xFF1C1F2A) : const Color(0xFFF5F5F5);
    final avatarBg = isDark ? const Color(0xFF1A2040) : const Color(0xFFEEF2FF);

    return AppBar(
      backgroundColor: appBarBg,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      titleSpacing: 0,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 0.75, color: dividerCol),
      ),
      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            // AI avatar + online dot
            Stack(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: avatarBg,
                  child: const Icon(
                    Icons.auto_awesome,
                    color: Color(0xFF2E5BFF),
                    size: 22,
                  ),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: const Color(0xFF22C55E),
                      shape: BoxShape.circle,
                      border: Border.all(color: appBarBg, width: 2),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Jobber AI',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: nameColor,
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    'Always here to help',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF22C55E),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            _AppBarAction(
              icon: Icons.cleaning_services_rounded,
              onTap: () => chatController.clearChat(),
              isDark: isDark,
              bg: actionBg,
            ),
            const SizedBox(width: 8),
          ],
        ),
      ),
    );
  }
}

// ─── App Bar Action Button ────────────────────────────────────
class _AppBarAction extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool isDark;
  final Color bg;

  const _AppBarAction({
    required this.icon,
    required this.onTap,
    required this.isDark,
    required this.bg,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(12),
          border: isDark
              ? Border.all(color: const Color(0xFF252836), width: 0.75)
              : null,
        ),
        child: const Icon(
          Icons.cleaning_services_rounded,
          size: 18,
          color: Color(0xFF2E5BFF),
        ),
      ),
    );
  }
}
