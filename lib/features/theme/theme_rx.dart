import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeRX {
  ThemeRX(SharedPreferences prefs)
      : prefs = prefs,
        subject = BehaviorSubject<ThemeMode>.seeded(_read(prefs));

  static const _key = 'is_dark';
  final SharedPreferences prefs;
  final BehaviorSubject<ThemeMode> subject;

  static ThemeMode _read(SharedPreferences p) {
    final saved = p.getBool(_key);
    if (saved == null) return ThemeMode.system;
    return saved ? ThemeMode.dark : ThemeMode.light;
  }

  ValueStream<ThemeMode> get stream => subject.stream;

  void setDark(bool dark) {
    prefs.setBool(_key, dark);
    subject.add(dark ? ThemeMode.dark : ThemeMode.light);
  }
}
