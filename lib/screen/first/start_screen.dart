import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:table_capstone/func/my_func.dart';
import 'package:table_capstone/screen/first/tutorial1.dart';

class startScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Figma Flutter Generator StartWidget - FRAME
    return Scaffold(body: Container(
        width: 360,
        height: 760,
        decoration: BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment(6.123234262925839e-17, 1),
              end: Alignment(-1, 6.123234262925839e-17),
              colors: [
                Color.fromRGBO(255, 187, 0, 1),
                Color.fromRGBO(255, 205, 67, 1)
              ]),
        ),
        child: Stack(children: <Widget>[
          Positioned(
              top: 285,
              left: 63,
              child: Text(
                'Shfting Table',
                textAlign: TextAlign.left,
                style: TextStyle(
                    color: Color.fromRGBO(255, 255, 255, 1),
                    fontFamily: 'Fredoka',
                    fontSize: 40,
                    letterSpacing:
                        0 /*percentages not used in flutter. defaulting to zero*/,
                    fontWeight: FontWeight.normal,
                    height: 1),
              )),
          Positioned(
              top: 195.9375,
              left: 115,
              child: Container(
                  width: 131.45326232910156,
                  height: 70.95488739013672,
                  child: Stack(children: <Widget>[
                    Positioned(
                        top: 0,
                        left: 17.925445556640625,
                        child: SvgPicture.asset(
                            'assets/images/table/table_left.svg',
                            semanticsLabel: 'vector')),
                    Positioned(
                        top: 0,
                        left: 0,
                        child: SvgPicture.asset(
                            'assets/images/table/table_top.svg',
                            semanticsLabel: 'vector')),
                    Positioned(
                        top: 21.286468505859375,
                        left: 17.925445556640625,
                        child: SvgPicture.asset(
                            'assets/images/table/table_middle.svg',
                            semanticsLabel: 'vector')),
                    Positioned(
                        top: 0,
                        left: 113.52781677246094,
                        child: SvgPicture.asset(
                            'assets/images/table/table_right.svg',
                            semanticsLabel: 'vector')),
                  ]))),
          Positioned(
              top: 410,
              left: 77,
              child: GestureDetector(
                onTap: () {
                  move_tutorial(context);
                },
                child: Container(
                    width: 207,
                    height: 57,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(40),
                        topRight: Radius.circular(40),
                        bottomLeft: Radius.circular(40),
                        bottomRight: Radius.circular(40),
                      ),
                      color: Color.fromRGBO(255, 255, 255, 1),
                      border: Border.all(
                        color: Color.fromRGBO(212, 212, 212, 1),
                        width: 1,
                      ),
                    )),
              )),
          Positioned(
              top: 424,
              left: 154,
              child: GestureDetector(
                  onTap: () {
                    move_tutorial(context);
                  },
                  child: Text(
                'Start',
                textAlign: TextAlign.left,
                style: TextStyle(
                    color: Color.fromRGBO(0, 0, 0, 1),
                    fontFamily: 'Fredoka',
                    fontSize: 25,
                    letterSpacing:
                        0 /*percentages not used in flutter. defaulting to zero*/,
                    fontWeight: FontWeight.normal,
                    height: 1),
              ))),
        ])));
  }
}
