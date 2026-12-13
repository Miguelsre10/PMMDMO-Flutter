import 'package:flutter/material.dart';

class Actividad1 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Actividad 1",
      home: Scaffold(
        appBar: AppBar(
          foregroundColor: Colors.white,
          title: Center(
            child: Text(
              "Mi presentación",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          backgroundColor: Colors.blue,
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(
            child: Column(
              children: [
                Icono(),
                Text(
                  "María Garcia",
                  style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
                ),
                Text(
                  "Desarrolladora movil",
                  style: TextStyle(fontSize: 20, color: Colors.grey),
                ),
                Email(),
                Padding(
                  padding: const EdgeInsets.only(bottom: 24.0),
                  child: Text(
                    "Me apasiona crear aplicaciones moviles que mejoren la vida de las personas",
                  ),
                ),
                BtnContacto(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class BtnContacto extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {print("Informacion");},
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        minimumSize: Size(200, 50),
        iconSize: 36,
        textStyle: TextStyle(fontSize: 22),
      ),
      child: Text("Contactar"),
    );
  }
}

class Email extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(30.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.mail, size: 25, color: Colors.blue,),
          Text("maria@email.com", style: TextStyle(fontSize: 20, color: Color(0xff010438),),),
        ],
      )
    );
  }
}

class Icono extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 100,
      backgroundColor: Colors.white,
      backgroundImage: NetworkImage(
        'https://picsum.photos/600/400',
      ),
    );
  }
}
