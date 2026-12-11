import 'package:flutter_bloc/flutter_bloc.dart';

/// Manages the active bottom navigation tab index in the Home shell.
class HomeNavCubit extends Cubit<int> {
  HomeNavCubit() : super(homeIndex);

  static const int homeIndex = 0;
  static const int chatIndex = 1;
  static const int profileIndex = 2;

  /// Switches the active tab when [index] is within the valid tab range.
  void selectTab(int index) {
    if (index != state && index >= homeIndex && index <= profileIndex) {
      emit(index);
    }
  }
}
