part of 'category_bloc.dart';

@immutable
sealed class CategoryState {}

final class CategoryInitial extends CategoryState {
  final int index;
  CategoryInitial({this.index = 0});
}
final class UpdateCategory extends CategoryState {
  final int index;
  UpdateCategory(this.index);
}
