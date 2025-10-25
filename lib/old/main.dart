import 'package:flutter/material.dart';
import 'package:myapp/models/old/moviePanel.dart';
//    


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Movie());
  }
}

class Demo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "geeksForgeeks",

          style: TextStyle(
            fontSize: 24, // Change font size
            fontWeight:
                FontWeight.bold, // Change font weight (bold, normal, etc.)
            fontStyle: FontStyle.italic, // Italic style
            color: Colors.black, // Change text color
            fontFamily: 'Poppins', // Use a custom font family
            letterSpacing: 2.0, // Adjust letter spacing
            wordSpacing: 5.0, // Adjust word spacing
          ),
        ),

        centerTitle: false,
        backgroundColor: const Color.fromARGB(255, 16, 248, 24),

        actions: <Widget>[
          IconButton(onPressed: () {}, icon: Icon(Icons.settings)),
          IconButton(onPressed: () {}, icon: Icon(Icons.search)),
          IconButton(onPressed: () {}, icon: Icon(Icons.account_box)),
        ],
        leading: Builder(
          builder: (BuildContext context) {
            return IconButton(
              icon: Icon(Icons.menu),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              child: Text('Drawer Header'),
              decoration: BoxDecoration(color: Colors.amber),
            ),
            ListTile(
              title: Text('HOME'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: Text('ABOUT THE COMPANY'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'Welcome to Thapa Technical !',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),

            Image.network(
              'https://tse4.mm.bing.net/th?id=OIP.WL21IY1Cw_39Gocs-LGnWQHaEo&pid=Api&P=0&h=180',
              height: 400,
              width: 400,
            )

          ],
        ),
      ),
    );
  }
}