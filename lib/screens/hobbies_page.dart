import 'package:flutter/material.dart';

class HobbiesPage extends StatelessWidget {
  const HobbiesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Stack(
        children:[ Container(
          width: double.infinity,
          height: MediaQuery.of(context).size.height*0.20,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceVariant,
            borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(250),
            ),
          ),
          child: Align(
            alignment: const Alignment(0.13, 0.3),
            child: Text('My hobbies',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onPrimary,
              fontSize: 28,
            ),),
            
          ),          
        ),
          Positioned(
      top: MediaQuery.of(context).size.height * 0.30, 
      left: 16,
      right: 16,
      child: Text(
        'A coder by passion, an athlete by spirit, and an artist at heart.',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 20,
          color: const Color(0xFF1F2937),

        ),
      ),
    ),
        ],
      ),
    );
  }
}