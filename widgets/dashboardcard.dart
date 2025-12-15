import 'package:flutter/material.dart';

class Dashboardcard extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const Dashboardcard({
    super.key,
  required this.icon,
  required this.title,
  required this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        elevation: 6.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon,
            size: 40,
            color: Theme.of(context).colorScheme.primary,),
            const SizedBox(height: 10,),
            Text(title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),)
          ],
        ),

      ),
    );
  }
}