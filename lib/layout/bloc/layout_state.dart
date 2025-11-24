part of 'layout_bloc.dart';

@immutable
sealed class LayoutState {}

class LayoutInitial extends LayoutState {
  final int index;
  LayoutInitial({this.index = 0});
}

class ShowScreen extends LayoutState {
  final int index;
  ShowScreen(this.index);
}
