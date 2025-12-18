import 'package:flutter/material.dart';
import 'package:portfolio/widgets/circularcard.dart';

class HobbiesPage extends StatelessWidget {
  const HobbiesPage({super.key});

  @override
  Widget build(BuildContext context) {
    const double headerHeight=300;
    const double overlap=160;
    return Scaffold(
      appBar: AppBar(),
      body: Stack(
        children:[ 
          Container(
  width: double.infinity,
  height: headerHeight, 
  decoration: BoxDecoration(
    color: Theme.of(context).colorScheme.surfaceVariant,
    borderRadius: const BorderRadius.vertical(
      bottom: Radius.circular(250),
    ),
  ),
  child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      const SizedBox(height: 40), 

      Text(
        'My hobbies',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Theme.of(context).colorScheme.onPrimary,
          fontSize: 28,
        ),
      ),

      const SizedBox(height: 12),

      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Text(
          'A coder by passion, an athlete by spirit, and an artist at heart.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 22,
            color: Theme.of(context).colorScheme.onPrimary.withOpacity(0.9),
          ),
        ),
      ),
    ],
  ),
),
SingleChildScrollView(
  child: Padding(
    padding: EdgeInsetsGeometry.all(16),
    child: Column(
      children: [
        SizedBox(height: headerHeight - overlap+120),
    
        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 150,
                child: Circularcard(
                  icon: Icons.sports_basketball,
                  title: 'Basketball',
                ),
              ),
            ),
            const SizedBox(width: 16), 
            Expanded(
              child: SizedBox(
                height: 150,
                child: Circularcard(
                  icon: Icons.computer,
                  title: 'Coding Enthusiast',
                ),
              ),
            ),
          ],
        ),
    
        const SizedBox(height: 16),
    
        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 150,
                child: Circularcard(
                  icon: Icons.mic,
                  title: 'Singing',
                ),
              ),
            ),  
             const SizedBox(width: 16),  
        Expanded(
          child: SizedBox(
            height: 150,
            child: Circularcard(
              icon: Icons.library_music,
              title: 'Playing Guitar',
            ),
          ),
        ),
          ],
        ),
    
     
      ],
    
    ),
  ),
),  
        ],
      ),
    );
  }
}