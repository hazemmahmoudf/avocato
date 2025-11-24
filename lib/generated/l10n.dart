// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `El Avocato`
  String get appTitle {
    return Intl.message('El Avocato', name: 'appTitle', desc: '', args: []);
  }

  /// `The largest platform for certified lawyers in Egypt`
  String get slogan {
    return Intl.message(
      'The largest platform for certified lawyers in Egypt',
      name: 'slogan',
      desc: '',
      args: [],
    );
  }

  /// `Create Account`
  String get registerTitle {
    return Intl.message(
      'Create Account',
      name: 'registerTitle',
      desc: '',
      args: [],
    );
  }

  /// `Sign up to get started`
  String get registerSubtitle {
    return Intl.message(
      'Sign up to get started',
      name: 'registerSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get name {
    return Intl.message('Name', name: 'name', desc: '', args: []);
  }

  /// `Enter first and last name`
  String get enterName {
    return Intl.message(
      'Enter first and last name',
      name: 'enterName',
      desc: '',
      args: [],
    );
  }

  /// `Email Address`
  String get emailAddress {
    return Intl.message(
      'Email Address',
      name: 'emailAddress',
      desc: '',
      args: [],
    );
  }

  /// `Enter email address`
  String get enterEmail {
    return Intl.message(
      'Enter email address',
      name: 'enterEmail',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get password {
    return Intl.message('Password', name: 'password', desc: '', args: []);
  }

  /// `Enter password`
  String get enterPassword {
    return Intl.message(
      'Enter password',
      name: 'enterPassword',
      desc: '',
      args: [],
    );
  }

  /// `Create Account`
  String get createAccount {
    return Intl.message(
      'Create Account',
      name: 'createAccount',
      desc: '',
      args: [],
    );
  }

  /// `Or`
  String get or {
    return Intl.message('Or', name: 'or', desc: '', args: []);
  }

  /// `Sign up with`
  String get signUpWith {
    return Intl.message('Sign up with', name: 'signUpWith', desc: '', args: []);
  }

  /// `Sign in with`
  String get signInWith {
    return Intl.message('Sign in with', name: 'signInWith', desc: '', args: []);
  }

  /// `Google`
  String get google {
    return Intl.message('Google', name: 'google', desc: '', args: []);
  }

  /// `Facebook`
  String get facebook {
    return Intl.message('Facebook', name: 'facebook', desc: '', args: []);
  }

  /// `Already have an account?`
  String get alreadyHaveAccount {
    return Intl.message(
      'Already have an account?',
      name: 'alreadyHaveAccount',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get login {
    return Intl.message('Login', name: 'login', desc: '', args: []);
  }

  /// `Sign in to continue`
  String get loginSubtitle {
    return Intl.message(
      'Sign in to continue',
      name: 'loginSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Don't have an account?`
  String get dontHaveAccount {
    return Intl.message(
      'Don\'t have an account?',
      name: 'dontHaveAccount',
      desc: '',
      args: [],
    );
  }

  /// `Create Account`
  String get createAccountLink {
    return Intl.message(
      'Create Account',
      name: 'createAccountLink',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get home {
    return Intl.message('Home', name: 'home', desc: '', args: []);
  }

  /// `My Reservations`
  String get myReservations {
    return Intl.message(
      'My Reservations',
      name: 'myReservations',
      desc: '',
      args: [],
    );
  }

  /// `Profile`
  String get profile {
    return Intl.message('Profile', name: 'profile', desc: '', args: []);
  }

  /// `Search for a lawyer or case...`
  String get searchHint {
    return Intl.message(
      'Search for a lawyer or case...',
      name: 'searchHint',
      desc: '',
      args: [],
    );
  }

  /// `All`
  String get categoriesAll {
    return Intl.message('All', name: 'categoriesAll', desc: '', args: []);
  }

  /// `Family Cases`
  String get categoriesFamily {
    return Intl.message(
      'Family Cases',
      name: 'categoriesFamily',
      desc: '',
      args: [],
    );
  }

  /// `Criminal Cases`
  String get categoriesCriminal {
    return Intl.message(
      'Criminal Cases',
      name: 'categoriesCriminal',
      desc: '',
      args: [],
    );
  }

  /// `Corporate Cases`
  String get categoriesCorporate {
    return Intl.message(
      'Corporate Cases',
      name: 'categoriesCorporate',
      desc: '',
      args: [],
    );
  }

  /// `Civil Cases`
  String get categoriesCivil {
    return Intl.message(
      'Civil Cases',
      name: 'categoriesCivil',
      desc: '',
      args: [],
    );
  }

  /// `Compensation Cases`
  String get categoriesCompensation {
    return Intl.message(
      'Compensation Cases',
      name: 'categoriesCompensation',
      desc: '',
      args: [],
    );
  }

  /// `Labor Cases`
  String get categoriesLabor {
    return Intl.message(
      'Labor Cases',
      name: 'categoriesLabor',
      desc: '',
      args: [],
    );
  }

  /// `Civil • Criminal • Commercial`
  String get civilCriminalCommercial {
    return Intl.message(
      'Civil • Criminal • Commercial',
      name: 'civilCriminalCommercial',
      desc: '',
      args: [],
    );
  }

  /// `Experienced lawyer specializing in civil, criminal, and commercial law with over 15 years of practice`
  String get lawyerDescription {
    return Intl.message(
      'Experienced lawyer specializing in civil, criminal, and commercial law with over 15 years of practice',
      name: 'lawyerDescription',
      desc: '',
      args: [],
    );
  }

  /// `View Profile`
  String get viewProfile {
    return Intl.message(
      'View Profile',
      name: 'viewProfile',
      desc: '',
      args: [],
    );
  }

  /// `Welcome back,`
  String get welcome {
    return Intl.message('Welcome back,', name: 'welcome', desc: '', args: []);
  }

  /// `Edit Profile`
  String get editProfile {
    return Intl.message(
      'Edit Profile',
      name: 'editProfile',
      desc: '',
      args: [],
    );
  }

  /// `Language`
  String get language {
    return Intl.message('Language', name: 'language', desc: '', args: []);
  }

  /// `Logout`
  String get logout {
    return Intl.message('Logout', name: 'logout', desc: '', args: []);
  }

  /// `EN`
  String get english {
    return Intl.message('EN', name: 'english', desc: '', args: []);
  }

  /// `AR`
  String get arabic {
    return Intl.message('AR', name: 'arabic', desc: '', args: []);
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
