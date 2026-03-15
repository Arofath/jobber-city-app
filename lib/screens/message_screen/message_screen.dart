// lib/screens/message_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_chat_types/flutter_chat_types.dart' as types;
import 'package:flutter_chat_ui/flutter_chat_ui.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/chat_controller.dart';
// កុំភ្លេច Import ChatController របស់អ្នកមកទីនេះផង
// import 'package:jobber_city_app/controllers/chat_controller.dart';

class MessageScreen extends StatefulWidget {
  const MessageScreen({super.key});

  @override
  State<MessageScreen> createState() => _MessageScreenState();
}

class _MessageScreenState extends State<MessageScreen> {
  // ហៅ Controller មកប្រើប្រាស់
  final ChatController chatController = Get.put(ChatController());

  // ── Design tokens ────────────
  static const Color _ink = Color(0xFF0F0F0F);
  static const Color _sentBg = Color(0xFF2E5BFF);
  static const Color _receivedBg = Color(0xFFF2F4FF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(context),
      // រុំ Chat ជាមួយ Obx ដើម្បីឱ្យវា Update ពេលមានសារថ្មី
      body: Obx(() {
        return Chat(
          messages: chatController.messages.toList(), // ទាញ List ពី Controller
          onSendPressed: (types.PartialText message) {
            chatController.sendMessage(message.text); // បញ្ជូនទៅ Controller
          },
          user: chatController.userProfile, // ទាញ User ពី Controller
          showUserAvatars: true,
          showUserNames: false,
          avatarBuilder: _buildAvatar,
          typingIndicatorOptions: TypingIndicatorOptions(
            typingUsers: chatController.isTyping.value
                ? [chatController.aiProfile]
                : [],
          ),
          theme: DefaultChatTheme(
            backgroundColor: const Color(0xFFF8F9FF),
            primaryColor: _sentBg,
            secondaryColor: _receivedBg,
            sentMessageBodyTextStyle: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              height: 1.45,
            ),
            receivedMessageBodyTextStyle: const TextStyle(
              color: Color(0xFF1A1A1A),
              fontSize: 14,
              height: 1.45,
            ),
            messageBorderRadius: 18,
            messageInsetsHorizontal: 14,
            messageInsetsVertical: 10,
            inputBackgroundColor: Colors.white,
            inputTextColor: _ink,
            inputTextStyle: const TextStyle(fontSize: 14, height: 1.4),
            inputPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 14,
            ),
            inputMargin: const EdgeInsets.fromLTRB(12, 0, 12, 16),
            inputBorderRadius: const BorderRadius.all(Radius.circular(20)),
            inputContainerDecoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.07),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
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
                    color: const Color(0xFF2E5BFF).withOpacity(0.35),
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
            typingIndicatorTheme: TypingIndicatorTheme(
              animatedCirclesColor: const Color(
                0xFF2E5BFF,
              ), // ពណ៌ចំណុចលោតៗ (ពណ៌ខៀវ)
              animatedCircleSize: 5.0,
              bubbleBorder: const BorderRadius.all(Radius.circular(27.0)),
              bubbleColor: const Color(0xFFF2F4FF), // ពណ៌ផ្ទៃខាងក្រោយរបស់វា
              countAvatarColor: const Color(0xFF2E5BFF),
              countTextColor: Colors.white,
              multipleUserTextStyle: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Color(0xFF1A1A1A),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildAvatar(types.User author) {
    if (author.id != chatController.aiProfile.id)
      return const SizedBox.shrink();

    return const Padding(
      padding: EdgeInsets.only(right: 8),
      child: CircleAvatar(
        radius: 16,
        backgroundColor: Color(0xFFEEF2FF),
        child: Icon(
          Icons.smart_toy_rounded,
          size: 20,
          color: Color(0xFF2E5BFF),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      titleSpacing: 0,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 1, color: const Color(0xFFEEEEEE)),
      ),
      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Stack(
              children: [
                const CircleAvatar(
                  radius: 20,
                  backgroundColor: Color(0xFFEEF2FF),
                  child: Icon(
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
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Jobber AI',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F0F0F),
                      letterSpacing: -0.2,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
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
              // ហៅ Clear Chat ពី Controller
              onTap: () => chatController.clearChat(),
            ),
            const SizedBox(width: 8),
          ],
        ),
      ),
    );
  }
}

class _AppBarAction extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _AppBarAction({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, size: 18, color: const Color(0xFF2E5BFF)),
      ),
    );
  }
}
