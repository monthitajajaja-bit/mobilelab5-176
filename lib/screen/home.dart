import 'package:flutter/material.dart';

class HomeWidget extends StatelessWidget {
  const HomeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Text Button
          TextButton(
            onPressed: () {
              print("Text Button clicked!");
            },
            child: const Text(
              "Click",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
          ),
          
          const SizedBox(height: 10),
          
          // Filled Button
          FilledButton(
            onPressed: () {
              print("Filled Button clicked!");
            },
            child: const Text(
              "Click",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
          ),
          
          const SizedBox(height: 10),
          
          // Outlined Button
          OutlinedButton(
            onPressed: () {
              print("Outlined Button clicked!");
            },
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Colors.blue, width: 2),
            ),
            child: const Text(
              "Click",
              style: TextStyle(
                fontSize: 25, 
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
          ),
          
          const SizedBox(height: 10),
          
          // Elevated Button
          ElevatedButton(
            onPressed: () {
              print("Elevated Button clicked!");
            },
            child: const Text(
              "Click",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}