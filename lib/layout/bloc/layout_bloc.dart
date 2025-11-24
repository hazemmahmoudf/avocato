import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';

part 'layout_event.dart';
part 'layout_state.dart';

class LayoutBloc extends Bloc<LayoutEvent, LayoutState> {
  LayoutBloc() : super(LayoutInitial()) {
    on<ChangeIndex>((event, emit) {
      emit(ShowScreen(event.index));
    });
  }
}
