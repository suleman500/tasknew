import 'package:flutter/material.dart';
import 'stylBotom.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomeScreen());
  }
}

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Color s = Colors.blue;

  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(title: styleTitel(s: "Change coler",i: s,)),
      backgroundColor: s,
      body: Column(children: [color(),
      color()]),
    );
  }

  Widget color() {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Container(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            StylBotom(
              s: "Yellow",
              o: () {
                setState(() {
                  s = Colors.yellowAccent;
                });
              },
            ),
            StylBotom(
              s: "blue",
              o: () {
                setState(() {
                  s = Colors.blueAccent;
                });
              },
            ),
            StylBotom(
              s: "Green",
              o: () {
                setState(() {
                  s = Colors.greenAccent;
                });
              },
            ),

            StylBotom(
              s: "Blak",
              o: () {
                setState(() {
                  s = Colors.black;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
