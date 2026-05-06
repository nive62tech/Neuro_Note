import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isRecording = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('NeuroNote'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Tap to speak your thoughts',
              style: TextStyle(fontSize: 18, color: Colors.white70),
            ),
            const SizedBox(height: 48),
            GestureDetector(
              onTap: () => setState(() => _isRecording = !_isRecording),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: _isRecording ? 110 : 90,
                height: _isRecording ? 110 : 90,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _isRecording
                      ? Colors.redAccent
                      : const Color(0xFF6C63FF),
                  boxShadow: [
                    BoxShadow(
                      color: (_isRecording ? Colors.redAccent : const Color(0xFF6C63FF))
                          .withOpacity(0.5),
                      blurRadius: 24,
                      spreadRadius: 4,
                    )
                  ],
                ),
                child: Icon(
                  _isRecording ? Icons.stop : Icons.mic,
                  color: Colors.white,
                  size: 40,
                ),
              ),
            ),
            const SizedBox(height: 32),
            Text(
              _isRecording ? 'Recording...' : '',
              style: const TextStyle(color: Colors.redAccent, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}