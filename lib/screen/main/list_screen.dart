import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Singleton.dart';
import '../../func/my_func.dart';
import '../bluetooth/home_bluetooth.dart';
import 'main_screen.dart';

class listScreen extends StatefulWidget {
  List<String> customData;

  listScreen({required this.customData});

  @override
  _listScreenState createState() => _listScreenState();
}

class _listScreenState extends State<listScreen> {
  List localArray = [];
  List localName = [];
  Singleton ble = Singleton();

  Widget make_custom_data() {
    print("get: ${widget.customData}");
    return ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.all(8.0),
        itemCount: widget.customData.length,
        itemBuilder: (BuildContext ctx, int idx) {
          var sub_array = widget.customData[idx].split(':');
          var ab = json.decode(sub_array[1]);

          return get_custom_item(ab, sub_array[0], idx); // array, name
        });
  }

  Widget make_recommend_data() {
    return FutureBuilder(
      future: loadAsset('assets/data/rcm.txt'),
      builder: (context, snapshot) {
        localArray.clear();
        localName.clear();

        final contents = snapshot.data.toString();
        final rows = contents.split('\n');

        //print("rows length: ${rows.length}");

        for (var row in rows) {
          if (row.length > 10) {
            row = row.replaceAll('[', '');
            row = row.replaceAll(']', '');
            var sub_array = row.split('@@');
            var data_sub_array = sub_array[0].split(',');

            localArray.add(data_sub_array);
            localName.add(sub_array[1]);
            //print("local: ${localArray}");
          }
        }

        return get_recommend_box(localArray, localName);
      },
    );
  }

  Widget get_recommend_box(var lst, var lst2) {
    return ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.all(8.0),
        itemCount: lst.length,
        itemBuilder: (BuildContext context, index) {
          return get_recommend_item(lst[index], lst2[index]);
        });
  }

  void delete_customItem() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setStringList("customData", widget.customData);
  }

  void check_alert() {
    showDialog(
        context: context,
        barrierDismissible: true, // 바깥 영역 터치시 닫을지 여부
        builder: (BuildContext context) {
          return AlertDialog(
            content: Text("The selection is complete."),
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
  }

  void check_alert_custom(var lst, String name, int idx) {
    showDialog(
        context: context,
        barrierDismissible: true, // 바깥 영역 터치시 닫을지 여부
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(name),
            content: Text(get_double_array2string(lst)),
            insetPadding: const EdgeInsets.fromLTRB(0, 80, 0, 80),
            actions: [
              MaterialButton(
                color: Colors.green,
                textColor: Colors.white,
                child: Text('Use'),
                onPressed: () {
                  setState(() {
                    ble.reset_bluetooth_array();

                    int cnt = 0;
                    for (int y = 0; y < 8; y++) {
                      for (int x = 0; x < 8; x++) {
                        ble.array_isChecked[y][x] = (lst[cnt] > 0);
                        ble.bluetooth_array[y][x] = lst[cnt];
                        cnt++;
                      }
                    }
                    Navigator.pop(context);
                  });
                },
              ),
              MaterialButton(
                color: Colors.red,
                textColor: Colors.white,
                child: Text('Delete'),
                onPressed: () {
                  setState(() {
                    widget.customData.removeAt(idx);
                    delete_customItem();
                    Navigator.pop(context);
                  });
                },
              ),
            ],
          );
        });
  }

  Widget get_recommend_item(var lst, String name) {
    if (name.length > 6) {
      name = name.substring(0, 7) + '..';
    }
    return GestureDetector(
        onTap: () {
          ble.get_recommend_changer(lst);
          check_alert();
          //print(lst);
        },
        child: Container(
          width: 70,
          color: Colors.white,
          child: Stack(
            children: [
              Positioned(
                  left: 15.5,
                  top: 30,
                  child: SvgPicture.asset(
                      'assets/images/icon/dataWindow_icon.svg',
                      width: 60,
                      height: 50,
                      semanticsLabel: 'vector')),
              Positioned(
                  left: 10,
                  top: 110,
                  child: Text(
                    name,
                    textAlign: TextAlign.center,
                  ))
            ],
          ),
        ));
  }

  Widget get_custom_item(var lst, String name, int idx) {
    if (name.length > 6) name = name.substring(0, 7) + '..';
    if (name.replaceAll(' ', '').length < 1) name = "noName";

    return GestureDetector(
        onTap: () {
          check_alert_custom(lst, name, idx);
        },
        child: Container(
          margin: EdgeInsets.fromLTRB(0, 0, 8.0, 0),
          width: 70,
          color: Colors.white,
          child: Stack(
            children: [
              Positioned(
                  left: 15.5,
                  top: 30,
                  child: SvgPicture.asset(
                      'assets/images/icon/dataWindow_icon.svg',
                      width: 60,
                      height: 50,
                      semanticsLabel: 'vector')),
              Positioned(
                  left: 10,
                  top: 110,
                  child: Text(
                    name,
                    textAlign: TextAlign.center,
                  ))
            ],
          ),
        ));
  }

  Future<String> loadAsset(String path) async {
    return await rootBundle.loadString(path);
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
                      top: 673,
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
                      top: 695.875,
                      left: 77,
                      child: Container(
                          width: 25,
                          height: 26.506696701049805,
                          child: Stack(children: <Widget>[
                            Positioned(
                                top: 0,
                                left: 0,
                                child: GestureDetector(
                                    onTap: () {
                                      move_page(context, MainScreen(), 1);
                                    },
                                    child: SvgPicture.asset(
                                        'assets/images/icon/home_icon1.svg',
                                        semanticsLabel: 'vector'))),
                          ]))),
                  Positioned(
                      top: 697.0625,
                      left: 265,
                      child: Container(
                          width: 18,
                          height: 24.9375,
                          child: Stack(children: <Widget>[
                            Positioned(
                                top: 0,
                                left: 0,
                                child: SvgPicture.asset(
                                    'assets/images/icon/book_icon1.svg',
                                    semanticsLabel: 'vector')),
                          ]))),
                  Positioned(
                      top: 680.6875,
                      left: 172,
                      child: Container(
                          width: 20,
                          height: 32.17742156982422,
                          child: Stack(children: <Widget>[
                            Positioned(
                                top: 0,
                                left: 0,
                                child: GestureDetector(
                                    onTap: () {
                                      move_page(context, homeBluetooth(), 1);
                                    },
                                    child: SvgPicture.asset(
                                        'assets/images/icon/bluetooth_icon.svg',
                                        semanticsLabel: 'vector'))),
                          ]))),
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
                      top: 155,
                      left: 20,
                      child: Text(
                        'Recommend',
                        textAlign: TextAlign.left,
                        style: TextStyle(
                            color: Color.fromRGBO(0, 0, 0, 1),
                            fontFamily: 'Fredoka',
                            fontSize: 25,
                            letterSpacing:
                                0 /*percentages not used in flutter. defaulting to zero*/,
                            fontWeight: FontWeight.normal,
                            height: 1),
                      )),
                  Positioned(
                      top: 410,
                      left: 20,
                      child: Text(
                        'Custom',
                        textAlign: TextAlign.left,
                        style: TextStyle(
                            color: Color.fromRGBO(0, 0, 0, 1),
                            fontFamily: 'Fredoka',
                            fontSize: 25,
                            letterSpacing:
                                0 /*percentages not used in flutter. defaulting to zero*/,
                            fontWeight: FontWeight.normal,
                            height: 1),
                      )),
                  Positioned(
                      top: 197,
                      left: 20,
                      child: Container(
                          width: 300,
                          height: 150,
                          child: make_recommend_data(), // 추천 데이터 생성
                          decoration: BoxDecoration(
                            color: Color.fromRGBO(255, 213, 97, 1),
                            borderRadius:
                                BorderRadius.all(Radius.circular(5.0)),
                          ))),
                  Positioned(
                      top: 460,
                      left: 20,
                      child: Container(
                          width: 300,
                          height: 150,
                          child: make_custom_data(),
                          decoration: BoxDecoration(
                            color: Color.fromRGBO(255, 213, 97, 1),
                          ))),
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
                      top: 38,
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
                      top: 29,
                      left: 34,
                      child: Container(
                          width: 124,
                          height: 2,
                          decoration: BoxDecoration(
                            color: Color.fromRGBO(255, 255, 255, 1),
                          ))),
                ]))));
  }
}
