import 'package:flutter/material.dart';



class ChatsPage extends StatelessWidget{
  const ChatsPage({super.key});

  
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
          TextField(
            decoration: InputDecoration(
              hintText: 'Search',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(25.0)),
              ),
              filled: true,
              fillColor: Colors.white,
            ),
          ),

          
          Expanded(child:  Center( 
            child: Text('Chats (coming soon...)', style: TextStyle(fontSize: 16),)),)
         
        ],
      ),
      ),
    );
  }
}