import 'package:flutter/material.dart';

class ResponseDisplay extends StatelessWidget {
  final String response;

  const ResponseDisplay({super.key, required this.response});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        response,
        style: const TextStyle(fontSize: 16),
      ),
    );
  }
}