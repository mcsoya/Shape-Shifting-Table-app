import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:table_capstone/customInfo.dart';
import 'package:table_capstone/screen/main/list_screen.dart';
import 'package:table_capstone/screen/main/main_screen.dart';
import 'package:transition/transition.dart';

import '../Singleton.dart';
import '../screen/first/tutorial1.dart';

void move_page(BuildContext context, Widget page_name, int num) {
  if (num == 0) {
    Navigator.push(context,
        Transition(child: page_name, transitionEffect: TransitionEffect.SCALE));
  }
  if (num == 1) {
    // Fade
    Navigator.push(context,
        Transition(child: page_name, transitionEffect: TransitionEffect.FADE));
  }
  if (num == 2) {
    // Left -> Right
    Navigator.push(
        context,
        Transition(
            child: page_name,
            transitionEffect: TransitionEffect.LEFT_TO_RIGHT));
  }
  if (num == 3) {
    // Right -> Left
    Navigator.push(
        context,
        Transition(
            child: page_name,
            transitionEffect: TransitionEffect.RIGHT_TO_LEFT));
  }
}

void move_listScreen(BuildContext context, List<String> lst) {
  Navigator.push(
      context,
    MaterialPageRoute(builder: (context) => listScreen(customData: lst))
  );
}

void move_tutorial(BuildContext context) async {
  SharedPreferences pref = await SharedPreferences.getInstance();
  try {
    bool result = pref.getBool("isTutorial") ?? false;
    if (result) move_page(context, MainScreen(), 1);
    else move_page(context, tutorial1Screen(), 1);
  } catch(e) {}
}

void set_tutorial_boolean(BuildContext context) async {
  SharedPreferences pref = await SharedPreferences.getInstance();
  try {
    await pref.setBool("isTutorial", true);
    move_page(context, MainScreen(), 1);
  } catch(e) {}
}

String get_double_array2string(var lst) {
  String result = "[";
  int cnt = 0;
  for(int y = 0; y < 8; y++) {
    result += "[";
    for(int x = 0; x < 8; x++) {
      result += lst[cnt++].toString();
      result += ((x < 7) ? ", " : ",");
    }
    result += "]";
    result += ((y < 7) ? "\n" : "");
  }
  result += "]";
  return result;
}


