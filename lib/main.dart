
import 'package:flutter/material.dart';

import 'package:whatsapp/pages/calls.dart';
import 'package:whatsapp/pages/communities.dart';
import 'package:whatsapp/pages/updates.dart';
import 'package:whatsapp/pages/chats.dart';

void main(){
  runApp(
    MaterialApp(
      theme: ThemeData(
        colorSchemeSeed: Colors.green,
        scaffoldBackgroundColor: Colors.white,
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: Colors.white,
         // indicatorColor: Colors.green.shade100,
          //labelTextStyle: MaterialStateProperty.all(
            //TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.green),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.white,
        ),
       
      ),
      home: HomePage(),
    ),
  );
}




class HomePage extends StatefulWidget{
  const HomePage({super.key});



  @override
  State<HomePage> createState(){
    return HomePageState();
  }
}






class HomePageState extends State<HomePage>{
 
 final pages = [
    ChatsPage(),
    UpdatesPage(),
    CommunitiesPage(),
    CallsPage(),
  ];

  int currentIndex = 0;

 @override
 Widget build(BuildContext context){
  return Scaffold(
    appBar: AppBar(
      leading: Builder(builder:( BuildContext context){
        return IconButton(
          onPressed: () {}, 
          icon: Icon(Icons.more_horiz_rounded,));
      }),
    //title : Text('WhatsApp', style: TextStyle(color: Colors.green,fontSize: 45,fontWeight: FontWeight.bold),),
      actions: [
        IconButton(onPressed: (){}, icon: Icon(Icons.camera_alt_outlined)),
        IconButton(onPressed: () {}, icon: Icon(Icons.add_circle_outlined), color: Colors.green,),
      ],
      flexibleSpace: Padding(padding: EdgeInsets.only(top: 80, left: 20),),
      //backgroundColor: Colors.red,
    ),



    body: pages[currentIndex],


    bottomNavigationBar : Container(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: Colors.grey,
            width: 0.5,
          ),
        ),
      ),
      child: NavigationBar(
      
      selectedIndex: currentIndex,
      onDestinationSelected: (int index){
        setState(() {
          currentIndex = index;
        });
      },
      destinations:[
      NavigationDestination(
        icon: Icon(Icons.message),
        label: "Chats"),
      NavigationDestination(
        icon: Icon(Icons.filter_tilt_shift),
        label: 'Updates',),
      NavigationDestination(
        icon: Icon(Icons.group), 
        label: 'Communauties'),
      NavigationDestination(
        icon: Icon(Icons.call), 
        label: 'Calls')]),
    ),

    floatingActionButton: FloatingActionButton(
      onPressed: () {},
      backgroundColor: Colors.green,
      child: Icon(Icons.add_comment, color: Colors.white,),),
    );
 }
}