import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@lazySingleton
class LocaleCubit extends Cubit<Locale> {
  LocaleCubit(this._preferences)
    : super(Locale(_preferences.getString('language') == 'en' ? 'en' : 'ar'));
  final SharedPreferences _preferences;
  Future<void> toggle() async {
    final next = state.languageCode == 'ar' ? 'en' : 'ar';
    emit(Locale(next));
    await _preferences.setString('language', next);
  }
}
