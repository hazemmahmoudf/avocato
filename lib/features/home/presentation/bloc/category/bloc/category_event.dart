part of 'category_bloc.dart';

@immutable
sealed class CategoryEvent {}

class ChangeCategory extends CategoryEvent {
  final int index;
  ChangeCategory(this.index);
}

