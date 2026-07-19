import 'image_scale_screen.dart';
import 'broadcast_selection_screen.dart';
import 'package:flutter/material.dart';
import 'video_screen.dart';
import 'audio_screen.dart';
import 'broadcast_channel.dart';



void main() {
  WidgetsFlutterBinding.ensureInitialized();
  BroadcastChannel.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CSE489 Assignment 2',
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _currentPage = 'Home';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_currentPage),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text('Menu', style: TextStyle(color: Colors.white, fontSize: 24)),
            ),
            ListTile(
              title: const Text('Broadcast Receiver'),
              onTap: () {
                Navigator.pop(context); // drawer বন্ধ করে
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const BroadcastSelectionScreen()),
                );
              },
            ),
            ListTile(
              title: const Text('Image Scale'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ImageScaleScreen()),
                );
              },
            ),
            ListTile(
              title: const Text('Video'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const VideoScreen()),
                );
              },
            ),
            ListTile(
              title: const Text('Audio'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AudioScreen()),
                );
              },
            ),
          ],
        ),
      ),
      body: Center(
        child: Text('Selected: $_currentPage', style: const TextStyle(fontSize: 20)),
      ),
    );
  }
}