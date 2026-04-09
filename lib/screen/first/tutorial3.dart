import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:table_capstone/func/my_func.dart';
import 'package:table_capstone/screen/first/tutorial1.dart';
import 'package:table_capstone/screen/first/tutorial2.dart';

import '../main/main_screen.dart';

class tutorial3Screen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Figma Flutter Generator Tutorial3Widget - FRAME
    return Scaffold(
        body: WillPopScope(
            onWillPop: () {
              return Future(() => false);
            },
            child: Container(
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
                      top: 703,
                      left: 27,
                      child: GestureDetector(
                          onTap: () {
                            move_page(context, tutorial2Screen(), 2);
                          },
                          child: Text(
                            'Prev',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Color.fromRGBO(255, 255, 255, 1),
                                fontFamily: 'Asap',
                                fontSize: 24,
                                letterSpacing:
                                    0 /*percentages not used in flutter. defaulting to zero*/,
                                fontWeight: FontWeight.normal,
                                height: 1),
                          ))),
                  Positioned(
                      top: 325,
                      left: 128,
                      child: Text(
                        'Good!',
                        textAlign: TextAlign.left,
                        style: TextStyle(
                            color: Color.fromRGBO(255, 255, 255, 1),
                            fontFamily: 'Asap',
                            fontSize: 40,
                            letterSpacing:
                                0 /*percentages not used in flutter. defaulting to zero*/,
                            fontWeight: FontWeight.normal,
                            height: 1),
                      )),
                  Positioned(
                      top: 35,
                      left: 114,
                      child: Container(
                          width: 18,
                          height: 18,
                          decoration: BoxDecoration(
                            color: Color.fromRGBO(255, 255, 255, 1),
                            borderRadius:
                                BorderRadius.all(Radius.elliptical(18, 18)),
                          ))),
                  Positioned(
                      top: 35,
                      left: 173,
                      child: Container(
                          width: 18,
                          height: 18,
                          decoration: BoxDecoration(
                            color: Color.fromRGBO(252, 253, 255, 1),
                            borderRadius:
                                BorderRadius.all(Radius.elliptical(18, 18)),
                          ))),
                  Positioned(
                      top: 35,
                      left: 233,
                      child: Container(
                          width: 18,
                          height: 18,
                          decoration: BoxDecoration(
                            color: Color.fromRGBO(4, 59, 255, 1),
                            borderRadius:
                                BorderRadius.all(Radius.elliptical(18, 18)),
                          ))),
                  Positioned(
                      top: 148.4375,
                      left: 122,
                      child: Container(
                          width: 123.45326232910156,
                          height: 143.5382537841797,
                          child: Stack(children: <Widget>[
                            Positioned(
                                top: 43.39990997314453,
                                left: 28.363338470458984,
                                child: SvgPicture.asset(
                                    'assets/images/check/check_white1.svg',
                                    semanticsLabel: 'vector')),
                            Positioned(
                                top: 0,
                                left: 0,
                                child: SvgPicture.asset(
                                    'assets/images/check/check_white2.svg',
                                    semanticsLabel: 'vector')),
                          ]))),
                  Positioned(
                      top: 414,
                      left: 75,
                      child: GestureDetector(
                          onTap: () {
                            set_tutorial_boolean(context);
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
                              )))),
                  Positioned(
                      top: 429,
                      left: 150,
                      child: GestureDetector(
                          onTap: () {
                            set_tutorial_boolean(context);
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
                ]))));
  }
}
