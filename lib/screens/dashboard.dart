import 'package:flutter/material.dart';
import 'package:portfolio/widgets/dashboardcard.dart';

const List<Map<String,dynamic>> dashboarditems=[
  
    {'title':'Profile','icon':Icons.person},
    {'title':'Work','icon':Icons.business_center},
    {'title':'Skill','icon':Icons.engineering},
    {'title':'Education','icon':Icons.school},
    {'title':'Hobbies','icon':Icons.favorite},
    {'title':'Favourite Food','icon':Icons.fastfood},
    
  
];



class Dashboard extends StatefulWidget {
  final VoidCallback onThemeToggle;
  const Dashboard({super.key, required this.onThemeToggle});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  @override
  Widget build(BuildContext context) {
    const double headerHeight = 300;
    const double overlap = 80;

    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: widget.onThemeToggle,
          ),
         
        ],
      ),
      body: SafeArea(
        child: Stack(
          children: [
            // Header
            Container(
              width: double.infinity,
              height: headerHeight,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceVariant,
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(250),
                ),
              ),
               child: Align(
            alignment: const Alignment(-0.7,-0.8 ),
            child: Text('My DashBoard',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 30,
              color: Theme.of(context).colorScheme.onPrimary,
            ),),
          )
            ),

            // Grid
            Expanded(
              child: Positioned(
                top: headerHeight - overlap,
                left: 0,
                right: 0,
                bottom: 0,
                child: GridView.builder(
                  padding: const EdgeInsets.all(16),
                  
                  gridDelegate: const  SliverGridDelegateWithFixedCrossAxisCount(
                   crossAxisCount: 2,
                      crossAxisSpacing: 16,
                   mainAxisSpacing: 16,
                ),
                  itemCount:dashboarditems.length ,
                  itemBuilder: (BuildContext context, int index) {  
                    final item=dashboarditems[index];
                    return DashboardCard(
                      icon:item['icon'],
                      title:item['title'],
                      onTap:(){
                        if(item['title']=='Portfolio'){
                          Navigator.pushNamed(context, '/profile');
                        }
                      }
              
                    );
                  },
                  
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
