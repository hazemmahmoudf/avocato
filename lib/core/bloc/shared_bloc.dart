import 'dart:ui';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'shared_event.dart';
part 'shared_state.dart';

class SharedBloc extends Bloc<SharedEvent, SharedState> {
  SharedBloc() : super(SharedInitial(locale: Locale("en"))) {
    on<ChangeLanguage>((event, emit) {
      emit((state as SharedInitial).copyWith(locale: Locale(event.lang)));
    });
  }
}
