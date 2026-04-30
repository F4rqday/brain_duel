import 'package:flutter/material.dart';

class LobbyScreen extends StatelessWidget {
  final String category;
  const LobbyScreen({super.key, required this.category});
  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: Text('Lobby')));
}
