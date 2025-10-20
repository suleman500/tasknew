import 'package:flutter/material.dart';

class StylBotom extends StatefulWidget {
  String s;
  VoidCallback o;
  StylBotom({required this.s, required this.o});

  @override
  State<StylBotom> createState() => _StylBotomState();
}

class _StylBotomState extends State<StylBotom> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
            child: Icon(
              Icons.people,
              color: Colors.orange,
              shadows: [Shadow(blurRadius: 5, color: Colors.deepPurpleAccent)],
            ),
          ),
          ElevatedButton(
            onPressed: () {
              widget.o();
            },
            child: Text(widget.s),
          ),
        ],
      ),
    );
  }
}

class styleTitel extends StatefulWidget {
  Color i;
  String s;
  Color o = Colors.deepPurple;
  styleTitel({required this.i, required this.s});

  @override
  State<styleTitel> createState() => _styleTitelState();
}

class _styleTitelState extends State<styleTitel> {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            color: Colors.brown,
            child: Text(
              widget.s,
              style: TextStyle(color: widget.o, backgroundColor: widget.i),
            ),
          ),

          ElevatedButton(
            onPressed: () {
              setState(() {
                widget.o = widget.i;
              });
            },
            child: Text("Hide"),
          ),

          ElevatedButton(
            onPressed: () {
              setState(() {
                widget.o = Colors.pink;
              });
            },
            child: Text("Hide"),
          ),
        ],
      ),
      centerTitle: true,
      backgroundColor: widget.i,
    );
  }
}
