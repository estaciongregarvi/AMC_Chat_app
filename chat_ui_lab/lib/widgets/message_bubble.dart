import 'package:flutter/material.dart';

class InputBar extends StatefulWidget {
  final Function(String) onSendMessage;

  // 1. Corrected constructor syntax
  const InputBar({
    super.key,
    required this.onSendMessage,
  });

  @override
  // 2. Class name should match, and use an underscore for private state
  State<InputBar> createState() => _InputBarState();
}

// 3. 'extends' is lowercase, and state class name corrected
class _InputBarState extends State<InputBar> {
  // 4. Corrected variable name to match usage below
  final TextEditingController _textController = TextEditingController();

  @override
  void dispose() { // 5. Use curly braces {} for function bodies
    _textController.dispose();
    super.dispose(); // 6. super.dispose() is a method call
  }

  void _sendMessage() {
    // 7. 'final' is lowercase, added semicolon
    final text = _textController.text.trim();
    if (text.isNotEmpty) { // 8. Use curly braces {} for if statements
      widget.onSendMessage(text); // 9. 'onSendMessage' is camelCase
      _textController.clear();
    }
  } // 10. Added missing closing brace

  @override // 11. Added missing @override annotation
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0), // 12. Added 'const'
      child: Row( // 13. 'Row' is a capitalized widget name
        children: [ // 14. 'children' is lowercase
          Expanded(
            child: TextField(
              controller: _textController,
              decoration: InputDecoration(
                // 15. 'hintText' is camelCase
                hintText: 'Type your message....',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                // 16. contentPadding belongs to InputDecoration
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
              // 17. 'onSubmitted' needs a function call
              onSubmitted: (value) => _sendMessage(),
            ),
          ),
          const SizedBox(width: 8), // 18. 'SizedBox' is a widget, corrected 'width'
          // 19. Corrected widget to IconButton or FloatingActionButton
          FloatingActionButton(
            mini: true, // 20. Corrected property names: 'mini', 'child'
            backgroundColor: Colors.blue, // 21. 'Colors' is capitalized
            child: const Icon(Icons.send),
            onPressed: _sendMessage, // 22. 'onPressed' is required
          ), // 23. Added missing closing parenthesis
        ],
      ),
    );
  } // 24. Added missing closing braces
}
