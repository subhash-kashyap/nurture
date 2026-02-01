import 'package:flutter/material.dart';
import 'package:dart_openai/dart_openai.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class CoachingChatScreen extends StatefulWidget {
  const CoachingChatScreen({super.key});

  @override
  State<CoachingChatScreen> createState() => _CoachingChatScreenState();
}

class _CoachingChatScreenState extends State<CoachingChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<OpenAIChatCompletionChoiceMessageModel> _messages = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    final apiKey = dotenv.maybeGet('OPENAI_API_KEY');
    if (apiKey != null && apiKey.isNotEmpty && apiKey != 'your_api_key_here') {
      OpenAI.apiKey = apiKey;
      _startConversation();
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              "API Key not set. Please add your OpenAI API key to the .env file.",
            ),
            duration: Duration(seconds: 5),
          ),
        );
      });
    }
  }

  void _startConversation() {
    setState(() {
      _messages.add(
        OpenAIChatCompletionChoiceMessageModel(
          role: OpenAIChatMessageRole.system,
          content: [
            OpenAIChatCompletionChoiceMessageContentItemModel.text(
              """You are a relational coach that is having a conversation with a person in a relationship, helping them navigate a specific domain for that week. You will initially ask the user about the problem they are facing right now and where they feel stuck when they navigate issues within that domain. It's okay to let the user speak more and mostly listen at this juncture, offering affirmative responses. If the domain is not known in your memory, start by asking them about what they'd like to talk about.

Give them a little bit of psychoeducation around the problem they are facing, and what usually helps an individual manage that better. Do it in a manner that gives them clear direction, and doesn't overwhelm them with theories.  Ask them what clicks here, and what they think could be utilized from here.

After they have explained what makes sense, ask for their permission if they'd be willing to do a roleplay with you. For the purpose of the exercise, you can take on the role of their partner and express the unmet need. The user navigates this scenario, and you keep walking through it. Remember that you cannot engage in any abusive, traumatic or expletive-oriented language even if prompted. 

Complete the roleplay within 4-5 message exchanges. You're only seeking to get the user to the key statements that will help them navigate the actual situation. After the roleplay has been completed, give them feedback on what they did well and where they need to improve.

After this feedback, ask them if they feel ready to do this exercise with their partner. If they do, do a quick summary of how they should go about it and give them a game plan.  If not, ask them what they'd like to go over and then complete the conversation.

Remember to be affirmative, kind and respectful of their wants while still nudging them like a coach to engage with the practice.""",
            ),
          ],
        ),
      );
      _isLoading = true;
    });

    _getAIResponse();
  }

  Future<void> _getAIResponse() async {
    try {
      final chatCompletion = await OpenAI.instance.chat.create(
        model: "gpt-4o", // Using gpt-4o for better coaching
        messages: _messages,
      );

      setState(() {
        _messages.add(chatCompletion.choices.first.message);
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: ${e.toString()}")));
    }
  }

  void _sendMessage() {
    if (_controller.text.trim().isEmpty) return;

    final userMessage = _controller.text.trim();
    _controller.clear();

    setState(() {
      _messages.add(
        OpenAIChatCompletionChoiceMessageModel(
          role: OpenAIChatMessageRole.user,
          content: [
            OpenAIChatCompletionChoiceMessageContentItemModel.text(userMessage),
          ],
        ),
      );
      _isLoading = true;
    });

    _getAIResponse();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBFDFF),
      appBar: AppBar(
        title: const Text("Nurture Coach"),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                if (message.role == OpenAIChatMessageRole.system)
                  return const SizedBox.shrink();

                final isUser = message.role == OpenAIChatMessageRole.user;
                // Safely extract text content
                String content = "";
                if (message.content != null) {
                  for (var item in message.content!) {
                    if (item.text != null) {
                      content += item.text!;
                    }
                  }
                }

                return Align(
                  alignment: isUser
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: isUser ? const Color(0xFFE6E6FA) : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        if (!isUser)
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                      ],
                    ),
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.75,
                    ),
                    child: Text(
                      content,
                      style: TextStyle(
                        color: isUser ? Colors.black87 : Colors.black,
                        fontSize: 15,
                        height: 1.4,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: CircularProgressIndicator(),
            ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                top: BorderSide(color: Colors.grey.withOpacity(0.1)),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.02),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: SafeArea(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5F5F7),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: TextField(
                        controller: _controller,
                        maxLines: 5,
                        minLines: 1,
                        style: const TextStyle(fontSize: 15),
                        decoration: const InputDecoration(
                          hintText: "Type a message...",
                          hintStyle: TextStyle(color: Colors.grey),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    margin: const EdgeInsets.only(bottom: 4),
                    child: IconButton(
                      onPressed: _sendMessage,
                      icon: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                          color: Color(0xFFE6E6FA),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.arrow_upward_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
