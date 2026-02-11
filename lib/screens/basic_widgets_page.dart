import 'package:flutter/material.dart';

class BasicWidgetsPage extends StatelessWidget {
  const BasicWidgetsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Basic Widgets"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Text widget
            const Text(
              "Welcome to Flutter",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // Row with Icon and Text
            const Row(
              children: [
                Icon(Icons.star, color: Colors.orange),
                SizedBox(width: 8),
                Text("Row Widget Example"),
              ],
            ),

            const SizedBox(height: 20),

            // Stack widget
            Stack(
              children: [
                Container(
                  height: 100,
                  width: double.infinity,
                  color: Colors.blueGrey,
                ),

                const Positioned(
                  top: 40,
                  left: 20,
                  child: Text(
                    "Stack Widget",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),


            Container(
              padding: const EdgeInsets.all(12),
              color: Colors.grey.shade200,

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Container Widget"),

                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Button Clicked"),
                        ),
                      );
                    },
                    child: const Text("Click"),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Second widget with button
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Card Widget"),

                    OutlinedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Card Button Clicked"),
                          ),
                        );
                      },
                      child: const Text("Click"),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
