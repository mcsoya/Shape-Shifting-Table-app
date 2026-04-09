import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:table_capstone/func/my_func.dart';
import 'package:table_capstone/screen/first/tutorial2.dart';
import 'package:table_capstone/screen/main/main_screen.dart';

class tutorial1Screen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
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
                      top: 420,
                      left: 50,
                      child: Text(
                        'It makes it easy to use\ntransformations of tables!',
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
                            move_page(context, tutorial2Screen(), 3);
                          },
                          child: Text(
                            'Next',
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
                      top: 330,
                      left: 81,
                      child: Text(
                        'Hello User!',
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
                            color: Color.fromRGBO(0, 55, 250, 1),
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
                            color: Color.fromRGBO(255, 255, 255, 1),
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
                            color: Color.fromRGBO(255, 255, 255, 1),
                            borderRadius:
                                BorderRadius.all(Radius.elliptical(18, 18)),
                          ))),
                  Positioned(
                      top: 172.1875,
                      left: 120,
                      child: Container(
                          width: 140.45326232910156,
                          height: 120.62330627441406,
                          child: Stack(children: <Widget>[
                            Positioned(
                                top: 63.859397888183594,
                                left: 0,
                                child: SvgPicture.asset(
                                    'assets/images/human1/human_body_a.svg',
                                    semanticsLabel: 'vector')),
                            Positioned(
                                top: 42.57292938232422,
                                left: 71.7017822265625,
                                child: SvgPicture.asset(
                                    'assets/images/human1/human_body_b.svg',
                                    semanticsLabel: 'vector')),
                            Positioned(
                                top: 7.095489501953125,
                                left: 17.925445556640625,
                                child: SvgPicture.asset(
                                    'assets/images/human1/human_head_a.svg',
                                    semanticsLabel: 'vector')),
                            Positioned(
                                top: 0,
                                left: 83.6520767211914,
                                child: SvgPicture.asset(
                                    'assets/images/human1/human_head_b.svg',
                                    semanticsLabel: 'vector')),
                          ]))),
                  Positioned(
                      top: 703,
                      left: 27,
                      child: GestureDetector(
                          onTap: () {
                            set_tutorial_boolean(context);
                          },
                          child: Text(
                            'Skip',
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
                ]))));
  }
}
