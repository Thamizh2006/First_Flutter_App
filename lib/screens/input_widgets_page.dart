// TODO Implement this library.
import 'package:flutter/material.dart';

class InputWidgetsPage extends StatefulWidget {
  const InputWidgetsPage({super.key});

  @override
  State<InputWidgetsPage> createState() => _InputWidgetsPageState();
}

class _InputWidgetsPageState extends State<InputWidgetsPage> {
  final TextEditingController nameController = TextEditingController();
  String course = "Flutter";
  bool terms = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Input Widgets")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Name",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            DropdownButton<String>(
              value: course,
              isExpanded: true,
              items: const [
                DropdownMenuItem(value: "Flutter", child: Text("Flutter")),
                DropdownMenuItem(value: "Dart", child: Text("Dart")),
              ],
              onChanged: (v) => setState(() => course = v!),
            ),
            CheckboxListTile(
              title: const Text("Accept Terms"),
              value: terms,
              onChanged: (v) => setState(() => terms = v!),
            ),
            ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text("Details"),
                    content: Text(
                      "Name: ${nameController.text}\nCourse: $course\nTerms: ${terms ? "Yes" : "No"}",
                    ),
                  ),
                );
              },
              child: const Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }
}