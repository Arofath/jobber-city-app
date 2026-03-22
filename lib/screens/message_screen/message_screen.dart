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

  // ── Design tokens ────────────
  static const Color _sentBg = Color(0xFF2E5BFF);

  @override
  Widget build(BuildContext context) {
    // 🌟 ទាញយកពន្លឺ និងពណ៌ពី Theme បច្ចុប្បន្ន
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = Theme.of(context).primaryColor;
    final scaffoldBg = Theme.of(context).scaffoldBackgroundColor;
    final cardColor = Theme.of(context).cardColor;
    final textColor =
        Theme.of(context).textTheme.bodyLarge?.color ?? Colors.black;

    return Scaffold(
      backgroundColor: scaffoldBg, // 🌟
      appBar: _buildAppBar(
        context,
        isDark,
        primaryColor,
      ), // 🌟 បញ្ជូនអថេរទៅ AppBar
      body: Obx(() {
        return Chat(
          messages: chatController.messages.toList(),
          onSendPressed: (types.PartialText message) {
            chatController.sendMessage(message.text);
          },
          user: chatController.userProfile,
          showUserAvatars: true,
          showUserNames: false,
          avatarBuilder: (user) => _buildAvatar(
            context,
            user,
            isDark,
            primaryColor,
          ), // 🌟 បញ្ជូន context និង theme
          typingIndicatorOptions: TypingIndicatorOptions(
            typingUsers: chatController.isTyping.value
                ? [chatController.aiProfile]
                : [],
          ),
          // 🌟 ប្រើប្រាស់ការត្រួតពិនិត្យ isDark ដើម្បីផ្លាស់ប្តូរពណ៌ Theme របស់ Chat ទាំងមូល
          theme: DefaultChatTheme(
            backgroundColor: isDark ? scaffoldBg : const Color(0xFFF8F9FF),
            primaryColor: _sentBg, // ពណ៌សារដែលយើងផ្ញើ (រក្សាពណ៌ខៀវដដែល)
            secondaryColor: isDark
                ? cardColor
                : const Color(0xFFF2F4FF), // ពណ៌សារដែល AI ផ្ញើមក
            sentMessageBodyTextStyle: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              height: 1.45,
            ),
            receivedMessageBodyTextStyle: TextStyle(
              color: textColor, // 🌟 ដូរពណ៌អក្សរ AI តាម Theme
              fontSize: 14,
              height: 1.45,
            ),
            messageBorderRadius: 18,
            messageInsetsHorizontal: 14,
            messageInsetsVertical: 10,
            inputBackgroundColor: isDark
                ? cardColor
                : Colors.white, // 🌟 ពណ៌ប្រអប់វាយអក្សរ
            inputTextColor: textColor, // 🌟
            inputTextStyle: const TextStyle(fontSize: 14, height: 1.4),
            inputPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 14,
            ),
            inputMargin: const EdgeInsets.fromLTRB(12, 0, 12, 16),
            inputBorderRadius: const BorderRadius.all(Radius.circular(20)),
            inputContainerDecoration: BoxDecoration(
              color: isDark ? cardColor : Colors.white, // 🌟
              borderRadius: BorderRadius.circular(20),
              border: isDark
                  ? Border.all(color: Colors.white10)
                  : null, // 🌟 បន្ថែមបន្ទាត់ពេល Dark Mode
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(
                    isDark ? 0.3 : 0.07,
                  ), // 🌟 សម្រួលស្រមោល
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
              animatedCirclesColor: primaryColor, // 🌟
              animatedCircleSize: 5.0,
              bubbleBorder: const BorderRadius.all(Radius.circular(27.0)),
              bubbleColor: isDark
                  ? cardColor
                  : const Color(0xFFF2F4FF), // 🌟 ពណ៌ប្រអប់ពេលកំពុងវាយ
              countAvatarColor: primaryColor,
              countTextColor: Colors.white,
              multipleUserTextStyle: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: textColor, // 🌟
              ),
            ),
          ),
        );
      }),
    );
  }

  // 🌟 បន្ថែម Parameters ដើម្បីងាយស្រួលគ្រប់គ្រងពណ៌
  Widget _buildAvatar(
    BuildContext context,
    types.User author,
    bool isDark,
    Color primaryColor,
  ) {
    if (author.id != chatController.aiProfile.id) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: CircleAvatar(
        radius: 16,
        backgroundColor: isDark
            ? primaryColor.withOpacity(0.15)
            : const Color(0xFFEEF2FF), // 🌟
        child: Icon(
          Icons.smart_toy_rounded,
          size: 20,
          color: isDark ? Colors.blue[300] : const Color(0xFF2E5BFF), // 🌟
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(
    BuildContext context,
    bool isDark,
    Color primaryColor,
  ) {
    return AppBar(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor, // 🌟
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      titleSpacing: 0,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(
          height: 1,
          color: Theme.of(context).dividerColor.withOpacity(0.1), // 🌟
        ),
      ),
      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: isDark
                      ? primaryColor.withOpacity(0.15)
                      : const Color(0xFFEEF2FF), // 🌟
                  child: Icon(
                    Icons.auto_awesome,
                    color: isDark
                        ? Colors.blue[300]
                        : const Color(0xFF2E5BFF), // 🌟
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
                      border: Border.all(
                        color: Theme.of(
                          context,
                        ).scaffoldBackgroundColor, // 🌟 យកពណ៌ Background មកធ្វើជា Border របស់ចំនុច Online
                        width: 2,
                      ),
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
                      color: Theme.of(
                        context,
                      ).textTheme.titleLarge?.color, // 🌟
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
              isDark: isDark, // 🌟 បញ្ជូនទៅប៊ូតុង
              primaryColor: primaryColor, // 🌟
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
  final bool isDark;
  final Color primaryColor;

  const _AppBarAction({
    required this.icon,
    required this.onTap,
    required this.isDark,
    required this.primaryColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: isDark
              ? Theme.of(context).dividerColor.withOpacity(0.05)
              : const Color(0xFFF5F5F5), // 🌟 ដូរ Background ប៊ូតុង Clean Chat
          borderRadius: BorderRadius.circular(12),
          border: isDark
              ? Border.all(color: Colors.white10)
              : null, // 🌟 បន្ថែមបន្ទាត់ស្តើងពេល Dark Mode
        ),
        child: Icon(
          icon,
          size: 18,
          color: isDark ? Colors.blue[300] : const Color(0xFF2E5BFF), // 🌟
        ),
      ),
    );
  }
}
