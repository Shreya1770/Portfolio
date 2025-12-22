import 'package:flutter/material.dart';

Widget foodSection({
  required String title,
  required List<Map<String, String>> items,
}){
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,

    children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Text(title,
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),),
      ),
      const SizedBox(height: 12),
      SizedBox(
        height: 220,
        child: ListView.builder(
              scrollDirection: Axis.horizontal,
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: items.length,
              itemBuilder: (context,index){
                return Container(
                  width: 150,
                  margin: EdgeInsets.only(right: 16),
        
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 6,
                        offset: const Offset(0, 4),
                      )
                    ]
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(16),
                          ),
                          child: Image.asset(
                            items[index]['image']!,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          items[index]['name']!,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 22,
                          ),
                        ),
                      )
                    ],
                  ),
                );
              
            }),
      ),
    ],
  );

}