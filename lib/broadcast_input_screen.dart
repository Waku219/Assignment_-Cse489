import 'package:flutter/material.dart';
import 'broadcast_result_screen.dart';
import 'broadcast_channel.dart';

class BroadcastInputScreen extends StatefulWidget {
  const BroadcastInputScreen({super.key});

  @override
  State<BroadcastInputScreen> createState() => _BroadcastInputScreenState();
}

class _BroadcastInputScreenState extends State<BroadcastInputScreen> {
  final TextEditingController _textController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Enter Broadcast Message')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _textController,
              decoration: const InputDecoration(
                labelText: 'Enter your message',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () async {
            BroadcastChannel.onMessageReceived = (receivedMessage) {
              if (mounted) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BroadcastResultScreen(
                      message: receivedMessage,
                    ),
                  ),
                );
              }
            };
            await BroadcastChannel.sendBroadcast(_textController.text);
          },
          child: const Text('Send Broadcast'),
        ),
          ],
        ),
      ),
    );
  }
}