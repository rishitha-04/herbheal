import 'package:flutter/material.dart';
import 'package:herb_heal/services/google_gemini_service.dart';

class ChatbotPage extends StatefulWidget {
  @override
  _ChatbotPageState createState() => _ChatbotPageState();
}

class _ChatbotPageState extends State<ChatbotPage> {
  final GoogleGeminiService _geminiService = GoogleGeminiService();
  final TextEditingController _controller = TextEditingController();
  String _response = '';
  bool _isLoading = false;

  void _sendMessage() async {
    final userInput = _controller.text.trim();
    if (userInput.isEmpty) return;

    setState(() {
      _isLoading = true;
      _response = '';
    });

    try {
      final reply = await _geminiService.getResponse(userInput);
      setState(() {
        _response = reply;
      });
    } catch (e) {
      setState(() {
        _response = '❌ Error: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }

    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('HerbBot 🤖')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  _response.isEmpty ? 'Ask me anything!' : _response,
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
            if (_isLoading) ...[
              SizedBox(height: 10),
              CircularProgressIndicator(),
            ],
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: 'Enter your message...',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                SizedBox(width: 8),
                IconButton(
                  icon: Icon(Icons.send),
                  onPressed: _sendMessage,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
