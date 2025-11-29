import 'package:flutter/material.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({Key? key}) : super(key: key);

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  List<Map<String, String>> messages = [
    {
      "role": "assistant",
      "content": "Hi there! I'm your AI fitness coach. How can I help you today?",
    },
  ];
  final TextEditingController _controller = TextEditingController();
  bool isLoading = false;

  void handleSendMessage() {
    if (_controller.text.trim().isEmpty) return;

    setState(() {
      messages.add({"role": "user", "content": _controller.text.trim()});
      _controller.clear();
      isLoading = true;
    });

    Future.delayed(const Duration(seconds: 1), () {
      final List<String> responses = [
        "Based on your goals, I'd recommend increasing your protein intake to support muscle recovery.",
        "Great progress! Your consistency with workouts is paying off. Let's adjust your cardio routine to maximize fat loss.",
        "I've analyzed your food logs, and it seems you might be consuming too many processed carbs. Let's work on some alternatives.",
        "Your workout intensity looks good! Consider adding more rest days to allow for proper recovery.",
        "Looking at your sleep patterns, you might want to focus on getting to bed earlier to improve recovery and energy levels.",
      ];
      final response = (responses..shuffle()).first;

      setState(() {
        messages.add({"role": "assistant", "content": response});
        isLoading = false;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget buildMessage(Map<String, String> message) {
    final bool isUser = message["role"] == "user";
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Card(
        color: isUser ? Colors.green[50] : Colors.white,
        margin: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!isUser)
                CircleAvatar(
                  backgroundColor: Colors.green[100],
                  child: Icon(Icons.message, color: Colors.green),
                ),
              if (!isUser) const SizedBox(width: 8),
              Flexible(
                child: Column(
                  crossAxisAlignment:
                      isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                  children: [
                    Text(
                      isUser ? "You" : "AI Coach",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(message["content"] ?? ""),
                  ],
                ),
              ),
              if (isUser) const SizedBox(width: 8),
              if (isUser)
                CircleAvatar(
                  backgroundColor: Colors.grey[300],
                  child: Icon(Icons.person, color: Colors.grey),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildLoading() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Card(
        color: Colors.white,
        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                backgroundColor: Colors.green[100],
                child: Icon(Icons.message, color: Colors.green),
              ),
              const SizedBox(width: 8),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _bouncingDot(0),
                  _bouncingDot(150),
                  _bouncingDot(300),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bouncingDot(int delay) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 8),
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
      builder: (context, value, child) {
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 2),
          width: 8,
          height: 8,
          decoration:
              BoxDecoration(color: Colors.green[400], shape: BoxShape.circle),
          transform: Matrix4.translationValues(0, -value, 0),
        );
      },
      onEnd: () {
        Future.delayed(Duration(milliseconds: 300)).then((_) {
          if (mounted) setState(() {});
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("AI Fitness Coach Chat"),
        backgroundColor:Color.fromARGB(255, 21, 198, 88),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(top: 12),
              itemCount: messages.length + (isLoading ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == messages.length && isLoading) {
                  return buildLoading();
                }
                return buildMessage(messages[index]);
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      onSubmitted: (_) => handleSendMessage(),
                      decoration: InputDecoration(
                        hintText: "Ask your AI fitness coach anything...",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        contentPadding:
                            const EdgeInsets.symmetric(horizontal: 12),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed:
                        _controller.text.trim().isEmpty || isLoading
                            ? null
                            : () => handleSendMessage(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[700],
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Icon(Icons.send),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
