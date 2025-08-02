import 'dart:math';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stackprac/list.dart';

class App extends StatefulWidget {
  const App({super.key});
  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final GlobalKey yesButtonKey = GlobalKey();
  int whatImg = 0;
  int angryImg = 0;
  int jokeIndex = 0;
  var positionX = 220.0;
  var positionY = 550.0;
  int what() {
    return Random().nextInt(5) + 1;
  }

  int angry() {
    return Random().nextInt(6) + 1;
  }

  int jokeInd() {
    if (jokeIndex == jokes.length - 1) {
      return 0;
    }
    return jokeIndex += 1;
  }

  @override
  void initState() {
    setState(() {
      whatImg = what();
      angryImg = angry();
    });
    super.initState();
  }

  void clickYes() {
    setState(() {
      positionX = 220.0;
      positionY = 550.0;
      whatImg = what();
      angryImg = angry();
      jokeIndex = jokeInd();
    });
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        elevation: 10,
        shadowColor: Colors.black12,
        content: SizedBox(
          width: 250,
          height: 230,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/gifs/angry${angryImg.toString()}.gif",
                    height: 150,
                    width: 150,
                  ),
                  Text(
                    jokes[jokeIndex],
                    maxLines: 3,
                    overflow: TextOverflow.visible,
                    style: GoogleFonts.radioCanada(
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade900,
                    ),
                  ),
                ],
              ),
              Positioned(
                top: 0,
                right: 0,
                child: IconButton(
                  icon: Icon(Icons.close),
                  onPressed: () {
                    Navigator.of(ctx).pop();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              Container(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "assets/gifs/what${whatImg.toString()}.gif",
                        width: 200,
                        height: 200,
                      ),
                      Text(
                        "Are you angry?",
                        style: GoogleFonts.pacifico(
                            fontSize: 35,
                            fontWeight: FontWeight.bold,
                            color: Colors.teal),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 120,
                top: 550,
                child: ElevatedButton(
                  onPressed: clickYes,
                  style: ElevatedButton.styleFrom(
                      elevation: 10,
                      shadowColor: const Color.fromARGB(255, 252, 238, 48),
                      backgroundColor: Colors.green),
                  child: Text(
                    "Yes",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: positionX,
                top: positionY,
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      positionX = getRandomX(context);
                      positionY = getRandomY(context);
                    });
                  },
                  style: ElevatedButton.styleFrom(
                      elevation: 10,
                      shadowColor: const Color.fromARGB(255, 252, 238, 48),
                      backgroundColor: Colors.green),
                  child: Text(
                    "No",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
}
