import 'package:flutter/material.dart';

class Circularcard extends StatelessWidget {
  final IconData icon;
  final  String title;
  const Circularcard({super.key,
  required this.icon,
  required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6.0,
      
      color: Theme.of(context).colorScheme.onPrimary,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
         Icon(icon,
         size: 50,
         color: Theme.of(context).colorScheme.primary,),
         const SizedBox(height: 10,),
         Text(title,
         style: TextStyle(fontSize: 20),)
        ],
      ),
     
    );
  }
}