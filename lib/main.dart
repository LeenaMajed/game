import 'package:flutter/material.dart';
import 'dart:math';
void main() {
  runApp(MaterialApp(
    home: Scaffold(
      backgroundColor: Colors.indigo,
      appBar: AppBar(
        title:  Text('تطابق صورة'
            ,style: TextStyle(
              color: Colors.white,
            ),
            ),
        backgroundColor: Colors.indigo[800],
      
      ),
      body: ImagePage(

      ),
    ),
  ));
}

class ImagePage extends StatefulWidget {
  const ImagePage({super.key});

  @override
  State<ImagePage> createState() => _ImagePageState();
}

class _ImagePageState extends State<ImagePage> {
    int leftImageNumber = 1;
    int rightImageNumber = 1;

    void changeImage(){
      leftImageNumber = Random().nextInt(8) + 1;// to space between the widgets words and images
      rightImageNumber = Random().nextInt(8) + 1;
    }
  @override

  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,// to space between the widgets words and images
      children: [

        Text(
          leftImageNumber == rightImageNumber ? 'مبروك لقد نجحت' :'حاول مرة أخرى',
              style: TextStyle(
              color: Colors.white,
              fontSize: 45.0,
            ),
        ),

        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            children: [
           Expanded(
            //flex:2,// to take 2/3 of the space
            child:
             TextButton(
               onPressed: () {
                setState(()// to change the state of the app
                 {
                  changeImage();
                });
                  
               }, 
              child: Image.asset('images/image-$leftImageNumber.png')
              ),
                      ),


            Expanded(
            child: 
             TextButton(
               onPressed: () {
              setState(()// to change the state of the app
                 {
                 changeImage();
                });
               }, 
              child: Image(
               image: AssetImage('images/image-$rightImageNumber.png'),

               ),
                        ),
            ),
          ],
          ),
        )
      ],
    );
  }
}

