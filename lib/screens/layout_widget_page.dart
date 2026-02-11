import 'package:flutter/material.dart';

class LayoutWidgetsPage extends StatelessWidget {
  const LayoutWidgetsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Layout Widgets")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 50,
                    color: Colors.blue,
                    child: const Center(child: Text("Expanded")),
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  width: 80,
                  height: 50,
                  color: Colors.green,
                  child: const Center(child: Text("Fixed")),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 10,
              children: List.generate(
                5,
                    (i) => Chip(label: Text("Item ${i + 1}")),
              ),
            ),
          ],
        ),
      ),
    );
  }
}