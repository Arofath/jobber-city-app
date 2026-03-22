import 'package:flutter_chat_types/flutter_chat_types.dart' as types;
import 'package:get/get.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:uuid/uuid.dart';

class ChatController extends GetxController {
  // ប្រើប្រាស់ API Key របស់អ្នក
  final String _apiKey = "AIzaSyAfS5uohqbZkn4UFIsDY6xnQseCqOMKm_Y";

  // បង្កើតអថេរសម្រាប់ទុកសារទាំងអស់ដើម្បីបង្ហាញក្នុង UI
  var messages = <types.Message>[].obs;
  var isTyping = false.obs;

  // កំណត់អត្តសញ្ញាណអ្នកប្រើប្រាស់ និង AI
  final userProfile = const types.User(id: 'user-id');
  final aiProfile = const types.User(
    id: 'jobber-ai-id',
    firstName: 'Jobber',
    lastName: 'AI',
  );

  late ChatSession _chatSession;

  @override
  void onInit() {
    super.onInit();
    _initGeminiChat();
    _loadWelcomeMessage();
  }

  // ១. រៀបចំ AI Model និង Chat Session
  void _initGeminiChat() {
    final model = GenerativeModel(
      model: "gemini-2.5-flash",
      apiKey: _apiKey,
      // កំណត់ Persona ឱ្យ AI ដឹងថាខ្លួនឯងជាអ្នកណា
      systemInstruction: Content.system(
        "You are Jobber AI, an expert career assistant inside the Jobber City app. "
        "Your job is to help users find jobs, write perfect CVs, prepare for interviews, "
        "and give professional career advice. Be concise, friendly, and professional. "
        "Reply in Khmer or English depending on the user's language.",
      ),
    );

    // ចាប់ផ្ដើម Session ថ្មីដែលវាអាចចងចាំប្រវត្តិឆាតបាន
    _chatSession = model.startChat();
  }

  // ២. សារស្វាគមន៍ដំបូង
  void _loadWelcomeMessage() {
    final welcomeMsg = types.TextMessage(
      author: aiProfile,
      createdAt: DateTime.now().millisecondsSinceEpoch,
      id: const Uuid().v4(),
      text:
          'Hello! 👋 I am Jobber AI Assistant.\n\nI can help you find jobs, provide tips on how to write an attractive CV/Resume, and answer all questions related to job interviews.\n\nIs there anything I can help you with today?',
    );
    messages.add(welcomeMsg);
  }

  // ៣. អនុគមន៍សម្រាប់បញ្ជូនសារទៅកាន់ Gemini
  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    // ក. បង្ហាញសាររបស់អ្នកប្រើប្រាស់ក្នុង UI ភ្លាមៗ
    final userMsg = types.TextMessage(
      author: userProfile,
      createdAt: DateTime.now().millisecondsSinceEpoch,
      id: const Uuid().v4(),
      text: text,
    );
    messages.insert(0, userMsg);

    isTyping.value = true; // បង្ហាញថា AI កំពុងវាយអក្សរ (optional)

    try {
      // ខ. បញ្ជូនសារទៅ Gemini រួចរង់ចាំចម្លើយ
      final response = await _chatSession.sendMessage(Content.text(text));

      final aiText =
          response.text ?? "សូមអភ័យទោស ខ្ញុំមិនអាចឆ្លើយតបបានទេនៅពេលនេះ។";

      // គ. បង្ហាញសាររបស់ AI ចូលទៅក្នុង UI
      final aiMsg = types.TextMessage(
        author: aiProfile,
        createdAt: DateTime.now().millisecondsSinceEpoch,
        id: const Uuid().v4(),
        text: aiText,
      );
      messages.insert(0, aiMsg);
    } catch (e) {
      // ករណីមានបញ្ហាអ៊ីនធឺណិត ឬ API
      final errorMsg = types.TextMessage(
        author: aiProfile,
        createdAt: DateTime.now().millisecondsSinceEpoch,
        id: const Uuid().v4(),
        text: "មានបញ្ហាបច្ចេកទេសបន្តិចបន្តួច សូមព្យាយាមម្ដងទៀត។ (Error: $e)",
      );
      messages.insert(0, errorMsg);
    } finally {
      isTyping.value = false;
    }
  }

  // ៤. លុបប្រវត្តិឆាតចោល និងចាប់ផ្ដើមថ្មី
  void clearChat() {
    messages.clear();
    _initGeminiChat(); // បង្កើត Session ថ្មីដើម្បីឱ្យវាភ្លេចរឿងចាស់
    _loadWelcomeMessage();
  }
}
