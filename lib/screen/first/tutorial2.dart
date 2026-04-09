import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:table_capstone/func/my_func.dart';
import 'package:table_capstone/screen/first/tutorial1.dart';
import 'package:table_capstone/screen/first/tutorial3.dart';

class tutorial2Screen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Figma Flutter Generator Group2Widget - GROUP
    return Scaffold(
        body: WillPopScope(
            onWillPop: () {
              return Future(() => false);
            },
            child: Container(
                width: 360,
                height: 760,
                child: Stack(children: <Widget>[
                  Positioned(
                      top: 0,
                      left: 0,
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
                                top: 420,
                                left: 44,
                                child: Text(
                                  'If you want to increase the \nutilization of the table...',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: Color.fromRGBO(255, 255, 255, 1),
                                      fontFamily: 'Asap',
                                      fontSize: 24,
                                      letterSpacing:
                                          0 /*percentages not used in flutter. defaulting to zero*/,
                                      fontWeight: FontWeight.normal,
                                      height: 1),
                                )),
                            Positioned(
                                top: 703,
                                left: 292,
                                child: GestureDetector(
                                    onTap: () {
                                      move_page(context, tutorial3Screen(), 3);
                                    },
                                    child: Text(
                                      'Next',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          color:
                                              Color.fromRGBO(255, 255, 255, 1),
                                          fontFamily: 'Asap',
                                          fontSize: 24,
                                          letterSpacing:
                                              0 /*percentages not used in flutter. defaulting to zero*/,
                                          fontWeight: FontWeight.normal,
                                          height: 1),
                                    ))),
                            Positioned(
                                top: 703,
                                left: 27,
                                child: GestureDetector(
                                    onTap: () {
                                      move_page(context, tutorial1Screen(), 2);
                                    },
                                    child: Text(
                                      'Prev',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          color:
                                              Color.fromRGBO(255, 255, 255, 1),
                                          fontFamily: 'Asap',
                                          fontSize: 24,
                                          letterSpacing:
                                              0 /*percentages not used in flutter. defaulting to zero*/,
                                          fontWeight: FontWeight.normal,
                                          height: 1),
                                    ))),
                            Positioned(
                                top: 329,
                                left: 132,
                                child: Text(
                                  'Uses',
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
                                      borderRadius: BorderRadius.all(
                                          Radius.elliptical(18, 18)),
                                    ))),
                            Positioned(
                                top: 35,
                                left: 173,
                                child: Container(
                                    width: 18,
                                    height: 18,
                                    decoration: BoxDecoration(
                                      color: Color.fromRGBO(4, 59, 255, 1),
                                      borderRadius: BorderRadius.all(
                                          Radius.elliptical(18, 18)),
                                    ))),
                            Positioned(
                                top: 35,
                                left: 233,
                                child: Container(
                                    width: 18,
                                    height: 18,
                                    decoration: BoxDecoration(
                                      color: Color.fromRGBO(255, 255, 255, 1),
                                      borderRadius: BorderRadius.all(
                                          Radius.elliptical(18, 18)),
                                    ))),
                          ]))),
                  Positioned(
                      top: 173,
                      left: 132,
                      child: Container(
                          width: 96,
                          height: 109.71428680419922,
                          child: Stack(children: <Widget>[
                            Positioned(
                                top: 0,
                                left: 0,
                                child: SvgPicture.asset(
                                    'assets/images/icon/document.svg',
                                    semanticsLabel: 'vector')),
                          ]))),
                ]))));
  }
}
