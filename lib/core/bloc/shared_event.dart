part of 'shared_bloc.dart';

@immutable
sealed class SharedEvent {}
 class ChangeLanguage extends SharedEvent{
  final String lang;
  ChangeLanguage(this.lang);
}
