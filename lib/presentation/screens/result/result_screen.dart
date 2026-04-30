import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  final String gameId;
  const ResultScreen({super.key, required this.gameId});
  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: Text('Result')));
}
