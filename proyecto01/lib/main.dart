import 'package:flutter/material.dart';
void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home:Scaffold(
            appBar: AppBar(
                title: Text("Mi primera App"),
                actions: [
                    IconButton(icon: Icon(Icons.info),
                    onPressed: (){
                        print("Informacion");
                    }),
                    IconButton(icon: Icon(Icons.adb),
                    onPressed:(){
                    }),
                    IconButton(icon: Icon(Icons.mood_bad),
                    onPressed:(){
                    }),
                ],
            ),
        )
    );
  }
}