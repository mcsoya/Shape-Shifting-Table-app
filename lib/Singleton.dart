import 'package:flutter_bluetooth_seria_changed/flutter_bluetooth_serial.dart';

class Singleton {
  static final Singleton _instance = Singleton._internal();
  factory Singleton() => _instance;

  String curMacAddress = "";
  bool is_ble_connected = false;
  bool isDisconnecting = false;
  bool isUploading = false;
  bool isConnecting = true;

  BluetoothDevice? connectDevice;
  BluetoothConnection? connection;
  int actuator_max = 9;
  int actuator_min = 0;
  int lineX = 8, lineY = 8;

  List bluetooth_array = [
    [0, 0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0, 0],
  ];

  List array_isChecked = [
    [false, false, false, false, false, false, false, false],
    [false, false, false, false, false, false, false, false],
    [false, false, false, false, false, false, false, false],
    [false, false, false, false, false, false, false, false],
    [false, false, false, false, false, false, false, false],
    [false, false, false, false, false, false, false, false],
    [false, false, false, false, false, false, false, false],
    [false, false, false, false, false, false, false, false],
  ];


  Singleton._internal() {
    // print("Singleton was created");
  }

  List<dynamic> get_bluetooth_array() {
    return bluetooth_array;
  }

  List<int> get_list_divisionOne() {
    List<int> result = [];
    for(int i = 0; i < bluetooth_array.length; i++) {
      for(int j = 0; j < bluetooth_array[i].length; j++) {
        result.add(bluetooth_array[i][j]);
      }
    }
    return result;
  }

  void change_array_value(int x, int y, int data) {
    if (data < actuator_min) bluetooth_array[y][x] = actuator_min;
    else if (data > actuator_max) bluetooth_array[y][x] = actuator_max;
    else bluetooth_array[y][x] = data;
  }

  int get_bluetooth_value(int x, int y) {
    return bluetooth_array[y][x];
  }

  bool get_bluetooth_state(int x, int y) {
    return array_isChecked[y][x];
  }

  void invert_bluetooth_state(int x, int y) {
    array_isChecked[y][x] = !array_isChecked[y][x];
  }

  void reset_bluetooth_array() {
    for(int y = 0; y < lineY; y++) {
      for(int x = 0; x < lineX; x++) {
        array_isChecked[y][x] = false;
        bluetooth_array[y][x] = actuator_min;
      }
    }
  }

  void operation_value(bool flag) {
    int plusData = 1;
    
    for(int y = 0; y < lineY; y++) {
      for(int x = 0; x < lineX; x++) {
        if(get_bluetooth_state(x, y)) {
          int result = (get_bluetooth_value(x, y) + ((flag) ? plusData : -plusData));
          change_array_value(x, y, result);
        }
      }
    }
  }

  void get_recommend_changer(var lst) {
    reset_bluetooth_array();

    int cnt = 0;
    for(int y = 0; y < 8; y++) {
      for(int x = 0; x < 8; x++) {
        int data = int.parse(lst[cnt++]);
        array_isChecked[y][x] = (data > 0);
        bluetooth_array[y][x] = data;
      }
    }
  }
}