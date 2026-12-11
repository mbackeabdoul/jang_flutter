import 'package:flutter/material.dart';

class FormB extends StatelessWidget{
  const FormB({super.key});
  @override
  Widget build(BuildContext context) {
      return Container(
        color: Colors.amber,
        child: ListView(
          padding: EdgeInsets.all(10),
          children: [
            AspectRatio(
              aspectRatio: 1,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.blue,
                ),
                child: Stack(
                  children:[
                    Positioned(
                      top: 12,
                      left: 12,
                       child: Container(
                        padding: EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(),
                        ),
                        child: Icon(Icons.arrow_back),
                       ),
                      ),
                      Positioned(
                        top: 12,
                        right: 12,
                        child: Container(
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.star, size: 15,),
                              SizedBox(width: 4,),
                              Text('4.8', style:TextStyle(fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                      )
                  ],
                ),
              ),
              
            ),
            SizedBox(height: 16,),
            Text('Il de Goree',
            style:TextStyle(fontWeight: FontWeight.bold),
          ),
          ],
        ),
      );
  }
}