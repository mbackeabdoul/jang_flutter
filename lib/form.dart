import 'package:flutter/material.dart';

Widget form() {
  return  Container(
    color: Colors.white,
    child: ListView(
      padding: EdgeInsets.all(15),
      children:[
        Row(
          children:[
            Icon(Icons.explore, size:30),
            SizedBox(width: 15),
            Text(
              'TERANGA',
              style:TextStyle(fontSize:20, 
              fontWeight: FontWeight.bold),
            ),
          ],
        ),
        SizedBox(height: 20),
 AspectRatio(
  aspectRatio: 4 / 5,
  child: Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(25),
      image: DecorationImage(
        image: AssetImage('images/image.png'),
        fit: BoxFit.cover,
      ),
    ),
    child: Stack(
      children :[
        Positioned(
          left:15,
          bottom:15,
          right:15,
          child: Container(
           padding: EdgeInsets.all(15),
           decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
              color: Colors.white,
            ),
            child :Row (
              children:[
                Icon(Icons.wb_sunny),
                SizedBox(width: 20),
                 Expanded(
                  // flex:1,
                  child: Text("lorem emsum blaa nalal ,slam laekrem respons", 
                  style: TextStyle(fontSize:15, 
                  ),
                  ),
                )
              ]
            ), 
            ),
        ),
      ]
    ),
  ),
),
    SizedBox(height:15),
     Text("Salam aleykoum balaa mala kala sala ?????",
     style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
     ),

      SizedBox(height:15),

     Text("lorem emsum blaa nalal kalaa, salamam mesueos ", 
     style: TextStyle(fontSize: 15, color: Colors.grey.shade700),

     ),
    SizedBox(height: 25),
        Container(
          height: 50,
          decoration :BoxDecoration(
            color:Colors.orange,
            borderRadius:BorderRadius.circular(25),
          ),
       child:Row(
        mainAxisAlignment:MainAxisAlignment.center,
        children:[
        Icon(Icons.arrow_forward, color:Colors.white),
        SizedBox(width: 10),
        Text("Xoolal Fiii", style:TextStyle(fontSize:18, fontWeight: FontWeight.bold, color:Colors.white),),
        ],
       ),
       ),
        SizedBox(height:10),
       TextButton(
        onPressed: () {},
         child :Text(
          "Jai deja un compte ?",
          style: TextStyle(color: Colors.red),
        ),
        
       ),
      ],
    ),
  );
}



