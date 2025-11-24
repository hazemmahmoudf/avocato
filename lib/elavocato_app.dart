import 'package:el_avocato/core/bloc/shared_bloc.dart';
import 'package:el_avocato/core/routes/app_route.dart';
import 'package:el_avocato/core/routes/routed.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'generated/l10n.dart';
import 'package:google_fonts/google_fonts.dart';

class ElavocatoApp extends StatelessWidget {
  const ElavocatoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_, child) {
          return BlocProvider(
            create: (context) => SharedBloc(),
            child: BlocBuilder<SharedBloc, SharedState>(
              builder: (context, state) {
                Locale? language;
                if(state is SharedInitial){
                  language=state.locale;
                }
                return MaterialApp(
                  debugShowCheckedModeBanner: false,
                  locale:  language,
                  localizationsDelegates: const [
                    S.delegate,
                    GlobalMaterialLocalizations.delegate,
                    GlobalWidgetsLocalizations.delegate,
                    GlobalCupertinoLocalizations.delegate,
                  ],

                  supportedLocales: S.delegate.supportedLocales,
                  onGenerateRoute: Routed.onGenerateRoute,
                  initialRoute: AppRoute.splash,
                  theme: ThemeData(
                    primarySwatch: Colors.green,
                    scaffoldBackgroundColor: Colors.white,
                    textTheme: GoogleFonts.tajawalTextTheme(
                      Theme
                          .of(context)
                          .textTheme,
                    ),
                  ),


                );
              },
            ),
          );
        }
    );
  }
}
