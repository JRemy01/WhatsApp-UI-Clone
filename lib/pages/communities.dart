import 'package:flutter/material.dart';



class CommunitiesPage extends StatelessWidget{
  const CommunitiesPage({super.key});

  
  @override
  Widget build(BuildContext context){

    return Scaffold(
      body: Container(
        color: const Color.fromARGB(176, 255, 255, 255),
        alignment:Alignment.topLeft,
        padding: EdgeInsets.only(left: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Chats', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24,),),
            SizedBox(height: 10,),
            Expanded(child:  Center( 
              child: Text('Communities (coming soon...)', style: TextStyle(fontSize: 16),)),)
          
          ],
        ),
        ),
    );
  }
}