import 'package:flutter/material.dart';
import 'package:portfolio/widgets/foodsection.dart';

class food extends StatelessWidget {
   food({super.key});
  final List<Map<String,String>> nonveg=[
    {
      'name':'Chicken',
      'image':'assets/images/Chicken.jpg',
    },
    {
      'name':'Fish',
      'image':'assets/images/fish.jpg',
    },
    {
      'name':'Egg Curry',
      'image':'assets/images/Egg.jpg',
    }

  ];
   final List<Map<String,String>> veg=[
    {
      'name':'Poha',
      'image':'assets/images/poha.jpg',
    },
    {
      'name':'Paneer',
      'image':'assets/images/Paneer.jpg',
    },
    {
      'name':'Pasta',
      'image':'assets/images/pasta.jpg',
    },
    {
      'name':'Dosa',
      'image':'assets/images/dosa.jpg',
    }

  ];
   final List<Map<String,String>> drinks=[
    {
      'name':'Cold Coffee',
      'image':'assets/images/coffee.jpg',
    },
    {
      'name':'Milk',
      'image':'assets/images/milk.jpg',
    },
    {
      'name':'Pomegranate Juice',
      'image':'assets/images/juice.jpg',
    },
    {
      'name':'Water',
      'image':'assets/images/water.jpg',
    }

  ];

  @override
  Widget build(BuildContext context) {
    const double headerHeight=300;
    const double overlap=140;
    return Scaffold(
      appBar: AppBar(),
      body: Stack(
        clipBehavior: Clip.none,
        children:[
        Container(
          width: double.infinity,
          height: headerHeight,
          
          decoration: BoxDecoration(
            borderRadius:BorderRadius.vertical(
              bottom:Radius.circular(250),
            ),
            color: Theme.of(context).colorScheme.surfaceVariant,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('My Favourite Food',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 28,
           color: Theme.of(context).colorScheme.onPrimary,
        ),)
      
            ],
          ),
          
        ),
        
        SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: headerHeight - overlap+120),
              
              foodSection(title: 'NonVeg', items: nonveg),
              const SizedBox(height: 24,),
              foodSection(title: 'Veg', items: veg),
              const SizedBox(height: 24,),
              foodSection(title: 'Drinks', items: drinks),
            ],
          ),
        ),
      
        // Positioned(
        //   top: headerHeight-overlap+60,
        //   left: 0,
        //   right: 0,
        //   height: 250,
        //   child:
           
        // ),
        
        
        ],
      ),




    );
  }
}