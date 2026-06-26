import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddListScreen extends StatefulWidget {
  const AddListScreen({super.key});

  @override
  State<AddListScreen> createState() => _AddListScreenState();
}

class _AddListScreenState extends State<AddListScreen> {
  final TextEditingController _controller = TextEditingController();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> addTodo() async {
    if (_controller.text.isEmpty) return; // don't save empty todos!

    await _firestore.collection('todos').add({
      'title': _controller.text,
      'isDone': false,
      'createdAt': DateTime.now(),
    });

    if (!mounted) return;
    Navigator.pop(context); // go back after saving
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Todo')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: 'Enter your todo...',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: addTodo, child: Text('Add Todo')),
          ],
        ),
      ),
    );
  }
}
