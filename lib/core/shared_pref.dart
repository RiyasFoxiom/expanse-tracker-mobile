import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:test_interview/core/constant.dart';
import 'package:test_interview/core/helpers/screen_helper.dart';
import 'package:test_interview/presentation/login/login_view.dart';

class SharedPref {
  SharedPreferences? sharedPref;

  Future<SharedPreferences> get _instance async =>
      sharedPref ??= await SharedPreferences.getInstance();

  Future<SharedPreferences> init() async {
    sharedPref = await _instance;
    return sharedPref!;
  }

  Future<bool> save({required String key, required dynamic value}) async {
    if (sharedPref == null) await init();
    switch (value.runtimeType) {
      case const (String):
        return await sharedPref!.setString(key, value);
      case const (bool):
        return await sharedPref!.setBool(key, value);
      case const (int):
        return await sharedPref!.setInt(key, value);
      case const (double):
        return await sharedPref!.setDouble(key, value);
      default:
        return await sharedPref!.setString(key, jsonEncode(value));
    }
  }

  Future<dynamic> getToken() async {
    if (sharedPref == null) await init();
    final String? userToken = sharedPref?.getString("token");
    if (userToken != null) {
      token = userToken;
    }
    return userToken;
  }

  Future<void> logout(BuildContext ctx) async {
    if (sharedPref == null) await init();
    token = "";
    await sharedPref?.clear();
    if (ctx.mounted) {
      Screen.openAsNewPage(ctx, LoginView());
    }
  }
}
