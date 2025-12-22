import 'package:flutter/material.dart';
import 'package:portfolio/widgets/dashboardcard.dart';
import 'package:portfolio/screens/Profile_Page.dart';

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
    const double overlap = 160;

    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: widget.onThemeToggle,
          ),
         
        ],
      ),
      body: Stack(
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
          // Positioned(
          //   top: headerHeight - overlap,
          //   left: 0,
          //   right: 0,
           
             SingleChildScrollView(
              child: Padding(padding: EdgeInsetsGeometry.all(16),
              child: Column(
                children: [
                  SizedBox(height: headerHeight - overlap),
                  Row(
                    children: [
                      Expanded(child: SizedBox(
                        height: 150,
                        child: DashboardCard(
                          icon: Icons.person,
                           title: 'Profile',
                            onTap: (){
                              Navigator.pushNamed(context, '/ProfilePage');
                            }
                            ),
                      )
                          ),
                          const SizedBox(width: 16,),
                          Expanded(child: SizedBox(
                            height: 150,
                            child: DashboardCard(
                              icon: Icons.business_center, 
                            title: 
                            'Work', onTap: (){}
                            ),
                          ),
                          ),
                    ],
                  ),
                  const SizedBox(height: 16,),
                  Row(
                    children: [
                      Expanded(child: SizedBox(
                        height: 150,
                        child: DashboardCard(
                          icon: Icons.engineering,
                           title: 'Skills',
                            onTap: (){
                              Navigator.pushNamed(context, '');
                            }
                            ),
                      )
                          ),
                          const SizedBox(width: 16,),
                          Expanded(child: SizedBox(
                            height: 150,
                            child: DashboardCard(
                              icon: Icons.school, 
                            title: 'Education',
                             onTap: (){}
                            ),
                          ),
                          ),
                    ],
                  ),
                  const SizedBox(height: 16,),
                  Row(
                    children: [
                      Expanded(child: SizedBox(
                        height: 150,
                        child: DashboardCard(
                          icon: Icons.favorite,
                           title: 'Hobbies',
                            onTap: (){
                              Navigator.pushNamed(context, '/HobbiesPage');
                            }
                            ),
                      )
                          ),
                          const SizedBox(width: 16,),
                          Expanded(child: SizedBox(
                            height: 150,
                            child: DashboardCard(
                              icon: Icons.fastfood, 
                            title: 'Favourite Food',
                             onTap: (){
                              Navigator.pushNamed(context, '/food');
                             }
                            ),
                          ),
                          ),
                    ],
                  ),
                  
              
                ],
              ),),
            ),
          
        ],
      ),
    );
  }
}