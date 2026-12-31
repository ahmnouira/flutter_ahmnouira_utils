import 'dart:convert';

import 'package:flutter/foundation.dart';

class Logger<T> {
  T? message;

  Logger({this.message});

  static void log(String message) {
    /*
    if (!AppData.dev) {
      return;
    }
    */
    if (kDebugMode) {
      print(message);
    }
  }

  static void api(String api) {
    logAPI(api);
  }

  static void logAPI(String api) {
    Logger.log('API: $api');
  }

  static void logHere() {
    return logClear('HERE');
  }

  static void logClear(String message) {
    if (kDebugMode) {
      print('*' * 10 + message + '*' * 10);
    }
  }

  static void logAnyClear(dynamic message) {
    if (kDebugMode) {
      print('${'*' * 10} $message ${'*' * 10}');
    }
  }

  static void log2(dynamic v1, dynamic v2) {
    if (kDebugMode) {
      print('********$v1-$v2********');
    }
  }

  static void log3(dynamic v1, dynamic v2, dynamic v3) {
    if (kDebugMode) {
      print('********$v1-$v2-$v3********');
    }
  }

  static void json(Object data) {
    try {
      if (kDebugMode) {
        print(jsonEncode(data));
      }
    } catch (e) {
      error(e);
    }
  }

  static void map(Map<String, dynamic> data) {
    if (kDebugMode) {
      print(data);
    }
  }

  static void error(Object e) {
    if (kDebugMode) {
      print({'error': e.toString()});
    }
  }
}
