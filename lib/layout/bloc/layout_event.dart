part of 'layout_bloc.dart';

@immutable
sealed class LayoutEvent {}

class ChangeIndex extends LayoutEvent {
  final int index;
  ChangeIndex(this.index);
}
