import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';

part 'category_event.dart';
part 'category_state.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  CategoryBloc() : super(CategoryInitial()) {
    on<ChangeCategory>((event, emit) {
      emit(UpdateCategory(event.index));
    });
  }
}
