import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bluetooth_seria_changed/flutter_bluetooth_serial.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:table_capstone/func/my_func.dart';
import 'package:table_capstone/screen/main/main_screen.dart';
import '../../Singleton.dart';
import '../main/list_screen.dart';

class homeBluetooth extends StatefulWidget {
  final bool start;
  const homeBluetooth({this.start = true});

  @override
  _homeBluetoothState createState() => _homeBluetoothState();
}

class _homeBluetoothState extends State<homeBluetooth> {
  bool _isScanning = false;
  Singleton ble = Singleton(); // 싱글톤 객체 생성

  StreamSubscription<BluetoothDiscoveryResult>? _streamSubscription;
  List<BluetoothDiscoveryResult> results =
      List<BluetoothDiscoveryResult>.empty(growable: true);
  bool isDiscovering = false;
  late List<String> customData;

  _homeBluetoothState();

  void get_custom_data() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    customData = prefs.getStringList("customData") ?? List<String>.empty(growable: true);
  }

  Widget get_bluetooth_widget(BluetoothDevice selectDevice) {
    String name = selectDevice.name.toString();
    String macAddress = selectDevice.address.toString();

    if (name.length > 21) {
      name = name.substring(0, 22) + "...";
    }

    return GestureDetector(
        onTap: () {
          /*
          if (ble.connectDevice != selectDevice) {
            ble.connectDevice = selectDevice;
            BluetoothConnection.toAddress(selectDevice.address)
                .then((_connection) {
              ble.connection = _connection;
            });
            Navigator.of(context).pop();
          } else {
            ble.connectDevice = null;
            Navigator.of(context).pop();
          }
          */
          ble.connectDevice = selectDevice;
          BluetoothConnection.toAddress(selectDevice.address)
              .then((_connection) {
            ble.connection = _connection;
          });
          Navigator.of(context).pop();
        },
        child: Container(
          width: 260,
          height: 50,
          margin: EdgeInsets.fromLTRB(0, 0, 0, 15),
          child: Stack(
            children: [
              Positioned(
                  left: 20,
                  top: 12,
                  child: GestureDetector(
                    child: SvgPicture.asset(
                        'assets/images/icon/monitor_icon.svg',
                        width: 27,
                        height: 25,
                        semanticsLabel: 'vector'),
                  )),
              Positioned(
                  left: 70,
                  top: 10,
                  child: Text(
                    name,
                    style: TextStyle(fontSize: 15, color: Colors.black),
                  )),
              Positioned(
                  left: 70,
                  top: 30,
                  child: Text(
                    macAddress,
                    style: TextStyle(fontSize: 11, color: Colors.white),
                  ))
            ],
          ),
          decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.all(Radius.circular(8.0)),
              border: Border.all(
                  color: Colors.orangeAccent)),
        ));
  }

  // "최초 작동시" 실행된다.
  @override
  void initState() {
    super.initState();
    get_custom_data();

    isDiscovering = widget.start;
    if (isDiscovering) {
      _startDiscovery();
    }
  }

  void _restartDiscovery() {
    setState(() {
      results.clear();
      isDiscovering = true;
    });

    _startDiscovery();
  }

  void _startDiscovery() {
    _streamSubscription =
        FlutterBluetoothSerial.instance.startDiscovery().listen((r) {
      setState(() {
        final existingIndex = results.indexWhere(
            (element) => element.device.address == r.device.address);
        if (r.device.name != null) {
          if (existingIndex >= 0)
            results[existingIndex] = r;
          else
            results.add(r);
        }
      });
    });

    _streamSubscription!.onDone(() {
      setState(() {
        isDiscovering = false;
      });
    });
  }

  @override
  void dispose() {
    // Avoid memory leak (`setState` after dispose) and cancel discovery
    _streamSubscription?.cancel();

    super.dispose();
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
                      top: 693,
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
                                      // Navigator.of(context).pop();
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
                                child: GestureDetector(
                                    onTap: () {
                                      get_custom_data();
                                      move_page(
                                          context,
                                          listScreen(customData: customData),
                                          1);
                                    },
                                    child: SvgPicture.asset(
                                        'assets/images/icon/book_icon2.svg',
                                        semanticsLabel: 'vector'))),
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
                                child: SvgPicture.asset(
                                    'assets/images/icon/bluetooth_icon.svg',
                                    semanticsLabel: 'vector')),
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
                        ),
                      )),
                  Positioned(
                    top: 130,
                    left: 295,
                    child: isDiscovering
                        ? FittedBox(
                      child: Container(
                        margin: new EdgeInsets.all(16.0),
                        child: CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      ),
                    )
                        : IconButton(
                      icon: Icon(Icons.replay),
                      onPressed: _restartDiscovery,
                    ),
                  ),
                  Positioned(
                      top: 146,
                      left: 40,
                      child: Container(
                        width: 280,
                        height: 440,
                        color: Colors.transparent,
                        child: ListView.builder(
                            itemCount: results.length,
                            itemBuilder: (BuildContext context, index) {
                              BluetoothDiscoveryResult result = results[index];
                              final device = result.device;
                              return get_bluetooth_widget(device);
                            }),
                      )),
                ]))));
  }
}
