import 'package:flutter/material.dart';
import 'layout_widget_page.dart';
import 'theme_page.dart';
import 'basic_widgets_page.dart';
import 'input_widgets_page.dart';
import 'button_page.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Flutter Designs")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          menuButton(context, "Theme Design Page", const ThemePage()),
          menuButton(context, "Basic Widgets Page", const BasicWidgetsPage()),
          menuButton(context, "Layout Widgets Page", const LayoutWidgetsPage()),
          menuButton(context, "Input Widgets Page", const InputWidgetsPage()),
          menuButton(context, "Button Types Page", const ButtonsPage()),
        ],
      ),
    );
  }

  Widget menuButton(BuildContext context, String title, Widget page) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => page),
          );
        },
        child: Text(title),
      ),
    );
  }
}