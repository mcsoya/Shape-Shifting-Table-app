import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math' as math;

import 'package:flutter_svg/svg.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:table_capstone/customInfo.dart';
import 'package:table_capstone/func/my_func.dart';
import 'package:table_capstone/screen/bluetooth/home_bluetooth.dart';
import 'package:table_capstone/screen/main/list_screen.dart';
import 'package:vibration/vibration.dart';

import '../../Singleton.dart';

class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  Singleton ble = Singleton(); // 싱글톤 객체 생성
  bool _loopActive = false, _buttonPressed = false; // 버튼 조작용 변수
  String? valueText; // 커스텀 이름
  String uploadText = "Upload";
  final TextEditingController _textFieldController = TextEditingController();
  late List<String> customData = [];

  @override
  void initState() {
    super.initState();
    print("hi");
    get_custom_data();
  }

  void get_custom_data() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      customData = prefs.getStringList("customData") ??
          List<String>.empty(growable: true);
    });
  }

  void set_custom_data(String data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    customData.add(data); // <- 문제의 코드
    setState(() {
      prefs.setStringList("customData", customData);
    });
  }

  void _WhilePressed(bool flag) async {
    if (_loopActive) return; // check if loop is active
    _loopActive = true;
    while (_buttonPressed) {
      setState(() {
        ble.operation_value(flag);
      });

      // wait a second
      await Future.delayed(Duration(milliseconds: 200));
    }

    _loopActive = false;
  }

  void _sendMessage() async {
    try {
      List<int> tmp = ble.get_list_divisionOne();
      ble.connection!.output.add(Uint8List.fromList(tmp));
      await ble.connection!.output.allSent;
    } catch (e) {
      // 에러는 무시하고 상태를 업데이트합니다.
      setState(() {});
    }
  }

  Widget create_bluetooth_table_line(int line) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        create_bluetooth_table_item(0, line),
        create_bluetooth_table_item(1, line),
        create_bluetooth_table_item(2, line),
        create_bluetooth_table_item(3, line),
        create_bluetooth_table_item(4, line),
        create_bluetooth_table_item(5, line),
        create_bluetooth_table_item(6, line),
        create_bluetooth_table_item(7, line),
      ],
    );
  }

  Widget create_bluetooth_table_item(int x, int y) {
    Singleton ble = Singleton();

    return GestureDetector(
        onTap: () {
          print("pos: ($x, $y)");
          setState(() {
            ble.invert_bluetooth_state(x, y);
          });
        },
        child: Container(
          width: 30,
          height: 20,
          child: Text(
            ble.bluetooth_array[y][x].toString(),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          decoration: BoxDecoration(
            border: Border.all(
                color: (ble.get_bluetooth_state(x, y)
                    ? Colors.green
                    : Colors.orangeAccent)),
            color: Colors.white60,
          ),
        ));
  }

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
                  color: Color.fromRGBO(255, 255, 255, 1),
                ),
                child: Stack(children: <Widget>[
                  Positioned(
                      top: 692,
                      left: 12,
                      child: Container(
                          width: 340,
                          height: 50,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(50),
                              topRight: Radius.circular(50),
                              bottomLeft: Radius.circular(50),
                              bottomRight: Radius.circular(50),
                            ),
                            boxShadow: [
                              BoxShadow(
                                  color: Color.fromRGBO(0, 0, 0, 0.25),
                                  offset: Offset(0, 2),
                                  blurRadius: 8)
                            ],
                            color: Color.fromRGBO(255, 255, 255, 1),
                            border: Border.all(
                              color: Color.fromRGBO(221, 221, 221, 1),
                              width: 1,
                            ),
                          ))),
                  Positioned(
                      top: 672,
                      left: 158,
                      child: Container(
                          width: 45,
                          height: 45,
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                  color: Color.fromRGBO(0, 0, 0, 0.25),
                                  offset: Offset(0, 1),
                                  blurRadius: 1)
                            ],
                            color: Color.fromRGBO(255, 187, 0, 1),
                            border: Border.all(
                              color: Color.fromRGBO(221, 221, 221, 1),
                              width: 1,
                            ),
                            borderRadius:
                                BorderRadius.all(Radius.elliptical(45, 45)),
                          ))),
                  Positioned(
                      top: 695.8800048828125,
                      left: 77,
                      child: Container(
                          width: 25,
                          height: 26.506696701049805,
                          child: Stack(children: <Widget>[
                            Positioned(
                                top: 0,
                                left: 0,
                                child: SvgPicture.asset(
                                    'assets/images/icon/home_icon2.svg',
                                    semanticsLabel: 'vector')),
                          ]))),
                  Positioned(
                      top: 695.875,
                      left: 265,
                      child: Container(
                          width: 18,
                          height: 24.9375,
                          child: Stack(children: <Widget>[
                            Positioned(
                                top: 0,
                                left: 0,
                                child: Container(
                                    width: 18,
                                    height: 24.9375,
                                    child: Stack(children: <Widget>[
                                      Positioned(
                                          top: 0,
                                          left: 0,
                                          child: GestureDetector(
                                              onTap: () {
                                                move_page(
                                                    context,
                                                    listScreen(
                                                        customData: customData),
                                                    1);
                                              },
                                              child: SvgPicture.asset(
                                                  'assets/images/icon/book_icon2.svg',
                                                  semanticsLabel: 'vector'))),
                                    ]))),
                          ]))),
                  Positioned(
                      top: 679.5,
                      left: 172,
                      child: GestureDetector(
                          onTap: () {
                            move_page(context, homeBluetooth(), 1);
                          },
                          child: Container(
                              width: 20,
                              height: 32.17742156982422,
                              child: Stack(children: <Widget>[
                                Positioned(
                                    top: 0,
                                    left: 0,
                                    child: SvgPicture.asset(
                                        'assets/images/icon/bluetooth_icon.svg',
                                        semanticsLabel: 'vector')),
                              ])))),
                  Positioned(
                      top: 729,
                      left: 85,
                      child: Text(
                        '홈',
                        textAlign: TextAlign.left,
                        style: TextStyle(
                            color: Color.fromRGBO(82, 82, 82, 1),
                            fontFamily: 'Inter',
                            fontSize: 10,
                            letterSpacing:
                                0 /*percentages not used in flutter. defaulting to zero*/,
                            fontWeight: FontWeight.normal,
                            height: 1),
                      )),
                  Positioned(
                      top: 729,
                      left: 265,
                      child: Text(
                        '목록',
                        textAlign: TextAlign.left,
                        style: TextStyle(
                            color: Color.fromRGBO(82, 82, 82, 1),
                            fontFamily: 'Inter',
                            fontSize: 10,
                            letterSpacing:
                                0 /*percentages not used in flutter. defaulting to zero*/,
                            fontWeight: FontWeight.normal,
                            height: 1),
                      )),
                  Positioned(
                      top: -1,
                      left: 0,
                      child: Container(
                          width: 360,
                          height: 115,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(0),
                              topRight: Radius.circular(0),
                              bottomLeft: Radius.circular(0),
                              bottomRight: Radius.circular(60),
                            ),
                            color: Color.fromRGBO(255, 187, 0, 1),
                          ))),
                  Positioned(
                      top: 37,
                      left: 33,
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
                      top: 28,
                      left: 34,
                      child: Container(
                          width: 124,
                          height: 2,
                          decoration: BoxDecoration(
                            color: Color.fromRGBO(255, 255, 255, 1),
                          ))),
                  Positioned(
                      top: 130,
                      left: 18,
                      child: Container(
                          width: 325,
                          height: 489,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(25),
                              topRight: Radius.circular(25),
                              bottomLeft: Radius.circular(25),
                              bottomRight: Radius.circular(25),
                            ),
                            boxShadow: [
                              BoxShadow(
                                  color: Color.fromRGBO(0, 0, 0, 0.25),
                                  offset: Offset(0, 2),
                                  blurRadius: 2)
                            ],
                            border: Border.all(
                              color: Color.fromRGBO(217, 217, 217, 1),
                              width: 1,
                            ),
                            gradient: LinearGradient(
                                begin: Alignment(6.123234262925839e-17, 1),
                                end: Alignment(-1, 6.123234262925839e-17),
                                colors: [
                                  Color.fromRGBO(255, 187, 0, 1),
                                  Color.fromRGBO(255, 198, 44, 1),
                                  Color.fromRGBO(255, 213, 97, 1),
                                  Color.fromRGBO(255, 224, 142, 1)
                                ]),
                          ))),
                  Positioned(
                      top: 512,
                      left: 55,
                      child: Container(
                          width: 40,
                          height: 47.11111068725586,
                          child: Stack(children: <Widget>[
                            Positioned(
                                top: 0,
                                left: 0,
                                child: GestureDetector(
                                    onTapDown: (event) {
                                      setState(() {
                                        if (!ble.isUploading)
                                          Vibration.vibrate(duration: 1000, amplitude: 35);    // 진동 효과

                                          _sendMessage(); // 리스트를 전송하는 함수
                                          showDialog(
                                              context: context,
                                              barrierDismissible: true, // 바깥 영역 터치시 닫을지 여부
                                              builder: (BuildContext context) {
                                                return AlertDialog(
                                                  content: Text("Stop uploading while vibrating..."),
                                                  insetPadding: const EdgeInsets.fromLTRB(0, 80, 0, 80),
                                                  actions: [
                                                    TextButton(
                                                      child: const Text('Ok'),
                                                      onPressed: () {
                                                        Navigator.of(context).pop();
                                                      },
                                                    ),
                                                  ],
                                                );
                                              });
                                      });
                                    },
                                    child: SvgPicture.asset(
                                        'assets/images/icon/download.svg',
                                        semanticsLabel: 'vector'))),
                          ]))),
                  Positioned(
                      top: 567,
                      left: 51,
                      child: Text(
                        uploadText,
                        textAlign: TextAlign.left,
                        style: TextStyle(
                            color: Color.fromRGBO(0, 0, 0, 1),
                            fontFamily: 'Fredoka',
                            fontSize: 15,
                            letterSpacing:
                                0 /*percentages not used in flutter. defaulting to zero*/,
                            fontWeight: FontWeight.normal,
                            height: 1),
                      )),
                  Positioned(
                      top: 151,
                      left: 33,
                      child: Container(
                          width: 296,
                          height: 297,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(0),
                              topRight: Radius.circular(0),
                              bottomLeft: Radius.circular(50),
                              bottomRight: Radius.circular(50),
                            ),
                            color: Color.fromRGBO(255, 255, 255, 1),
                          ))),
                  Positioned(
                      top: 160,
                      left: 45,
                      child: GestureDetector(
                          onTap: () {
                            showDialog(
                                context: context,
                                builder: (context) {
                                  return AlertDialog(
                                    title: Text(
                                      'Make your model',
                                      style: TextStyle(fontSize: 17),
                                    ),
                                    content: TextField(
                                      onChanged: (value) {
                                        setState(() async {
                                          valueText = value;
                                        });
                                      },
                                      controller: _textFieldController,
                                      decoration: InputDecoration(
                                          hintText: "Set the name here"),
                                    ),
                                    actions: <Widget>[
                                      MaterialButton(
                                        color: Colors.green,
                                        textColor: Colors.white,
                                        child: Text('Save'),
                                        onPressed: () {
                                          setState(() {
                                            String transform_cs_info =
                                                "${valueText ?? 'noName'}:${ble.get_list_divisionOne()}";

                                            set_custom_data(transform_cs_info);
                                            Navigator.pop(context);
                                          });
                                        },
                                      ),
                                      MaterialButton(
                                        color: Colors.red,
                                        textColor: Colors.white,
                                        child: Text('Cancel'),
                                        onPressed: () {
                                          setState(() {
                                            Navigator.pop(context);
                                          });
                                        },
                                      ),
                                    ],
                                  );
                                });
                          },
                          child: Text(
                            'Save',
                            textAlign: TextAlign.left,
                            style: TextStyle(
                                color: Color.fromRGBO(0, 0, 0, 1),
                                fontFamily: 'Fredoka',
                                fontSize: 15,
                                letterSpacing:
                                    0 /*percentages not used in flutter. defaulting to zero*/,
                                fontWeight: FontWeight.normal,
                                height: 1),
                          ))),
                  Positioned(
                      top: 160,
                      left: 283,
                      child: GestureDetector(
                          onTap: () {
                            setState(() {
                              ble.reset_bluetooth_array();
                            });
                          },
                          child: Text(
                            'Reset',
                            textAlign: TextAlign.left,
                            style: TextStyle(
                                color: Color.fromRGBO(0, 0, 0, 1),
                                fontFamily: 'Fredoka',
                                fontSize: 15,
                                letterSpacing:
                                    0 /*percentages not used in flutter. defaulting to zero*/,
                                fontWeight: FontWeight.normal,
                                height: 1),
                          ))),
                  Positioned(
                      top: 502,
                      left: 277,
                      child: Container(
                          width: 40,
                          height: 50,
                          child: Stack(children: <Widget>[
                            Positioned(
                                top: 0,
                                left: 0,
                                child: Transform.rotate(
                                    angle: 0,
                                    child: GestureDetector(
                                      onTapDown: (event) {
                                        if (!_buttonPressed) {
                                          _buttonPressed = true;
                                          _WhilePressed(true);
                                        }
                                      },
                                      onTapUp: (event) {
                                        _buttonPressed = false;
                                      },
                                      child: SvgPicture.asset(
                                          'assets/images/icon/blue_up.svg',
                                          semanticsLabel: 'vector'),
                                    ))),
                          ]))),
                  Positioned(
                      top: 542,
                      left: 277,
                      child: Container(
                          width: 40,
                          height: 50,
                          child: Stack(children: <Widget>[
                            Positioned(
                                top: 0,
                                left: 0,
                                child: Transform.rotate(
                                    angle: 0,
                                    child: GestureDetector(
                                        onTapDown: (event) {
                                          if (!_buttonPressed) {
                                            _buttonPressed = true;
                                            _WhilePressed(false);
                                          }
                                        },
                                        onTapUp: (event) {
                                          _buttonPressed = false;
                                        },
                                        child: SvgPicture.asset(
                                            'assets/images/icon/blue_down.svg',
                                            semanticsLabel: 'vector')))),
                          ]))),
                  Positioned(
                      top: 200,
                      left: 50,
                      child: Container(
                        width: 260,
                        height: 200,
                        color: Colors.transparent,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            create_bluetooth_table_line(0),
                            create_bluetooth_table_line(1),
                            create_bluetooth_table_line(2),
                            create_bluetooth_table_line(3),
                            create_bluetooth_table_line(4),
                            create_bluetooth_table_line(5),
                            create_bluetooth_table_line(6),
                            create_bluetooth_table_line(7),
                          ],
                        ),
                      )),
                ]))));
  }
}
