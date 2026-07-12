import 'package:flutter/material.dart';
import 'broadcast_input_screen.dart';
import 'battery_screen.dart';

class BroadcastSelectionScreen extends StatefulWidget {
  const BroadcastSelectionScreen({super.key});

  @override
  State<BroadcastSelectionScreen> createState() => _BroadcastSelectionScreenState();
}

class _BroadcastSelectionScreenState extends State<BroadcastSelectionScreen> {
  String _selectedType = 'Custom';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Select a broadcast type')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            DropdownButton<String>(
              value: _selectedType,
              isExpanded: true,
              items: const [
                DropdownMenuItem(value: 'Custom', child: Text('Custom broadcast receiver')),
                DropdownMenuItem(value: 'Battery', child: Text('System battery notification receiver')),
              ],
              onChanged: (value) {
                setState(() {
                  _selectedType = value!;
                });
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (_selectedType == 'Custom') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const BroadcastInputScreen()),
                  );
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const BatteryScreen()),
                  );
                }
              },
              child: const Text('Proceed'),
            ),
          ],
        ),
      ),
    );
  }
}