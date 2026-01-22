import 'dart:ui'; // علشان نجيب لغة الجهاز
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleCubit extends Cubit<Locale> {
  LocaleCubit() : super(const Locale('en'));

  Future<void> loadSavedLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString('locale');

    if (code != null) {
      // لو فيه لغة محفوظة، استخدمها
      emit(Locale(code));
    } else {
      // لو مفيش، افتح بلغة الجهاز
      final systemLocale = window.locale.languageCode;
      emit(Locale(systemLocale));
    }
  }

  Future<void> changeLocale(String languageCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('locale', languageCode);
    emit(Locale(languageCode));
  }
}
