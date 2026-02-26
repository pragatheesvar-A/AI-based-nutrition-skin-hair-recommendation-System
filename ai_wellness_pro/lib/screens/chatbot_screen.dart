import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;
  ChatMessage(this.text, this.isUser) : timestamp = DateTime.now();
}

class ChatbotScreen extends StatefulWidget {
  const ChatbotScreen({super.key});

  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  final List<ChatMessage> _messages = [];
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isTyping = false;

  // --- Gemini Setup ---
  // Note: For a production app, never hardcode keys. Use environment variables.
  static const String _apiKey = 'YOUR_GEMINI_API_KEY_HERE';
  late final GenerativeModel _model;
  late final ChatSession _chat;

  @override
  void initState() {
    super.initState();
    _messages.add(
      ChatMessage(
        "Hello! I am your Advanced Wellness AI. I'm powered by deep learning to help you with precision nutrition, skincare routines, and fitness science. How can I assist you today?",
        false,
      ),
    );

    // Initialize Gemini (using a fallback mock if key is default)
    if (_apiKey != 'YOUR_GEMINI_API_KEY_HERE') {
      _model = GenerativeModel(model: 'gemini-1.5-flash', apiKey: _apiKey);
      _chat = _model.startChat(
        history: [
          Content.text(
            "You are a specialized AI Wellness Expert. Your goal is to provide scientific, data-driven advice on nutrition, skincare, and fitness. Be professional, encouraging, and focused on health. If asked about unrelated topics, politely steer back to wellness.",
          ),
        ],
      );
    }
  }

  Future<void> _sendMessage() async {
    final String text = _controller.text.trim();
    if (text.isEmpty || _isTyping) return;

    setState(() {
      _messages.add(ChatMessage(text, true));
      _isTyping = true;
      _controller.clear();
    });

    _scrollToBottom();

    try {
      String responseText = "";

      if (_apiKey == 'YOUR_GEMINI_API_KEY_HERE') {
        // Fallback Mock "ChatGPT-like" thinking logic if no API key
        await Future.delayed(const Duration(seconds: 1));
        responseText = _getMockAIResponse(text);
      } else {
        final content = Content.text(text);
        final response = await _chat.sendMessage(content);
        responseText =
            response.text ??
            "I'm sorry, I couldn't process that. Please try again.";
      }

      setState(() {
        _isTyping = false;
        _messages.add(ChatMessage(responseText, false));
      });
    } catch (e) {
      setState(() {
        _isTyping = false;
        _messages.add(
          ChatMessage(
            "Connection Error: Please ensure your Gemini API key is configured correctly.",
            false,
          ),
        );
      });
    }

    _scrollToBottom();
  }

  String _getMockAIResponse(String query) {
    // A more sophisticated mock for demo purposes
    query = query.toLowerCase();
    if (query.contains("weight") || query.contains("lose"))
      return "Based on nutritional science, losing weight effectively requires a metabolic deficit. I recommend a balanced intake of 40% Protein, 30% Complex Carbs, and 30% Healthy Fats. Check your 'Nutrition' tab for a customized daily kcal target.";
    if (query.contains("skin") || query.contains("acne"))
      return "Skin health is a reflection of internal health. For acne-prone skin, focus on low-glycemic foods and ensure your routine includes Niacinamide and proper UV protection. I suggest scanning your face in the 'Vision Lab' for a 3D analysis.";
    return "I've analyzed your query regarding wellness. To provide the most precise answer, please check your personalized biometric data in the Nutrition and Vision Lab sections. Is there a specific part of your routine you'd like to optimize?";
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeOutCubic,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [const Color(0xFF121212), const Color(0xFF1a1a1a)],
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.auto_awesome,
                        color: Color(0xFF00d2ff),
                        size: 28,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'WELLNESS PRO AI',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 2.0,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(color: Colors.white10),

                // Chat Area
                Expanded(
                  child: ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.only(bottom: 20),
                    itemCount: _messages.length,
                    itemBuilder: (context, index) {
                      final msg = _messages[index];
                      return _buildChatGPTBubble(msg);
                    },
                  ),
                ),

                // Typing Indicator
                if (_isTyping)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        SpinKitThreeBounce(
                          color: const Color(0xFF00d2ff),
                          size: 15,
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          "AI is thinking...",
                          style: TextStyle(color: Colors.white30, fontSize: 12),
                        ),
                      ],
                    ),
                  ),

                // Input Area
                const SizedBox(height: 10),
                Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2d2d2d),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.white10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _controller,
                          onSubmitted: (_) => _sendMessage(),
                          style: const TextStyle(color: Colors.white),
                          decoration: const InputDecoration(
                            hintText: "Message Wellness AI...",
                            hintStyle: TextStyle(color: Colors.white24),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 15,
                            ),
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_upward,
                          color: Colors.white,
                        ),
                        onPressed: _sendMessage,
                        style: IconButton.styleFrom(
                          backgroundColor: _isTyping
                              ? Colors.white10
                              : const Color(0xFF00d2ff),
                          padding: const EdgeInsets.all(12),
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildChatGPTBubble(ChatMessage msg) {
    return FadeIn(
      duration: const Duration(milliseconds: 300),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
        decoration: BoxDecoration(
          color: msg.isUser
              ? Colors.transparent
              : Colors.white.withOpacity(0.02),
          border: Border(
            bottom: BorderSide(
              color: Colors.white.withOpacity(0.05),
              width: 0.5,
            ),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: msg.isUser ? Colors.deepPurple : const Color(0xFF00d2ff),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                msg.isUser ? Icons.person : Icons.auto_awesome,
                size: 20,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    msg.isUser ? "You" : "Wellness AI",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    msg.text,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
