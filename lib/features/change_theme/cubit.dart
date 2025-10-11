import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:thimar_ccic_2025_g1/core/logic/cache_helper.dart';
import 'package:thimar_ccic_2025_g1/core/logic/theme.dart';
import 'package:thimar_ccic_2025_g1/features/change_theme/states.dart';

import '../../core/logic/helper_methods.dart';

class ChangeThemeCubit extends Cubit<ChangeThemeStates> {
  ChangeThemeCubit() : super(ChangeThemeStates());

  void toggleTheme() {
    AppTheme.isDark = !AppTheme.isDark;
    CacheHelper.isDark = AppTheme.isDark;
    emit(ChangeThemeState());
  }
}
