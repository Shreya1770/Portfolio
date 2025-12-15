import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  // This property must be final
  final VoidCallback onThemeToggle;

  // REMOVED 'const' because onThemeToggle is a function (not constant)
  // and Home is a StatefulWidget (mutable).
  Home({super.key, required this.onThemeToggle});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    final currentColorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
       
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            // Calls the function passed from main.dart
            onPressed: widget.onThemeToggle,
          ),
        ],
      ),
      body: Stack(
        clipBehavior: Clip.none,
        children: 
        [
          Container(
          width: double.infinity,
          height: MediaQuery.of(context).size.height*0.20,
          
          decoration: BoxDecoration(
            color: currentColorScheme.surfaceVariant,
            
            borderRadius: const BorderRadius.vertical(
             bottom: Radius.circular(250),
            )
          ),
          child: Align(
            alignment: const Alignment(0, -0.2),
            child: Text(
                  'Profile',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: currentColorScheme.onPrimary,
                  ),
                ),
          ),
        ),
        Positioned(
          
          left: 0,
           top: MediaQuery.of(context).size.height*0.12,
           right: 0,
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                 
                
                Container(
                  width: 160,
                  height: 160,
                  
                  
                  decoration: BoxDecoration(
                    color: currentColorScheme.surfaceVariant,
                    shape: BoxShape.circle,
                    image: const DecorationImage(
                      image: AssetImage('assets/images/profile.jpg'),
                      fit: BoxFit.cover,
                      alignment: Alignment.center,
                      ),
                      
                
                  ),
                
                ),
                const SizedBox(height: 10,),
               
                Text(
                  'Shreya Srivastava',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text('Faizabad-Ayodhya , India',
                style: TextStyle(
                  fontSize: 18,

                ),),
                SizedBox(height: 10,),
                Card(
                  child: 
                    Column(
                      children: [
                        ListTile(
                          leading: Icon(Icons.email,
                          color: Colors.grey,
                          size: 30,),
                          title: const Text('Email',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            
                          ),),
                          subtitle: Text('ms.shreya770@gmail.com',
                          style: TextStyle(
                            fontSize: 18,
                          ),),
                        ),
                        SizedBox(height: 10,),
                        Divider(
                          thickness: 1,
                           height: 32,
                           color: Theme.of(context).dividerColor.withOpacity(0.6),
                        ),
                         SizedBox(height: 10,),
                        ListTile(
                          leading: Icon(Icons.phone,
                          size: 30,
                          color: Colors.grey,),
                          title: Text('Phone',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),),
                          subtitle: Text('8884465120',
                          style: TextStyle(
                            fontSize: 18,
                          ),),
                    
                        ),
                        SizedBox(height: 10,),
                        
                        Divider(
                           thickness: 1,
                           height: 32,
                           color: Theme.of(context).dividerColor.withOpacity(0.6),
                        ),
                         SizedBox(height: 20,),
                        ListTile(
                          leading: Icon(Icons.location_on,
                          size: 30,
                          color: Colors.grey,),
                          title: Text('Address',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),),
                          subtitle: Text('Sector-22,Exortica Fresco Society',
                          style: TextStyle(
                            fontSize: 18,
                          ),),
                         
                        ),
                         SizedBox(height: 10,),
                    
                      ],
                    ),
                ),
              ],
             
            ),
          ),
        )
        ]
      )
    );
  }
}