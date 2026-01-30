import 'package:flutter/material.dart';
import '../services/firestore_service.dart';

class AddRiddleScreen extends StatefulWidget {
  @override
  State<AddRiddleScreen> createState() => _AddRiddleScreenState();
}

class _AddRiddleScreenState extends State<AddRiddleScreen> {
  final _questionController = TextEditingController();
  final _answerController = TextEditingController();
  final _timeController = TextEditingController();

  final FirestoreService _firestoreService = FirestoreService();

  void _submitRiddle() async {
    await _firestoreService.addRiddle(
      question: _questionController.text.trim(),
      answer: _answerController.text.trim(),
      time: int.parse(_timeController.text.trim()),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Riddle added successfully")),
    );

    _questionController.clear();
    _answerController.clear();
    _timeController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Riddle (Admin)")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _questionController,
              decoration: const InputDecoration(labelText: "Question"),
            ),
            TextField(
              controller: _answerController,
              decoration: const InputDecoration(labelText: "Answer"),
            ),
            TextField(
              controller: _timeController,
              decoration: const InputDecoration(labelText: "Time (seconds)"),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _submitRiddle,
              child: const Text("Add Riddle"),
            ),
          ],
        ),
      ),
    );
  }
}
