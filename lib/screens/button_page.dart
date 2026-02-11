import 'package:flutter/material.dart';

class ButtonsPage extends StatelessWidget {
  const ButtonsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Button Types")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            ElevatedButton(onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                content:Text("Elevated Button Clicked")
              ));
            },
                style:ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor:Colors.white,
                ),child: const Text("Elevated")),
            TextButton(onPressed: () {ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
              content:Text("Text button clicked")
            ));}, child: const Text("Text Button")),
            OutlinedButton(onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                  content:Text("Outlined button clicked")
              ));
            },
                style:ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor:Colors.white,
                ),
                child: const Text("Outlined")),
            IconButton(onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text("Like Button Clicked")));
            }, icon: const Icon(Icons.favorite)),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}