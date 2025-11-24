part of 'shared_bloc.dart';

@immutable
sealed class SharedState {}

final class SharedInitial extends SharedState {
    final Locale locale;
     SharedInitial({required this.locale});
     SharedInitial copyWith({Locale? locale}){
      return SharedInitial(locale: locale??this.locale);
     }
}


