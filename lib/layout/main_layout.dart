import 'package:el_avocato/features/home/presentation/bloc/category/bloc/category_bloc.dart';
import 'package:el_avocato/layout/widgets/btn_navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../features/home/presentation/ui/home_screen.dart';
import '../features/my reservations/presentation/ui/my_reservations_screen.dart';
import '../features/profile/presentation/ui/profile_screen.dart';
import 'bloc/layout_bloc.dart';

class MainLayout extends StatelessWidget {
  const MainLayout({super.key});

  @override
  Widget build(BuildContext context) {
    List screens = [
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => CategoryBloc(),
          ),
         
        ],
        child: HomeScreen(),
      ),
      MyReservationsScreen(),
      ProfileScreen(),
    ];

    return BlocBuilder<LayoutBloc, LayoutState>(
      builder: (context, state) {
        int currentIndex = 0;

        if (state is ShowScreen) {
          currentIndex = state.index;
        }

        return Scaffold(
          extendBody: true,
          resizeToAvoidBottomInset: true,
          body: screens[currentIndex],
          bottomNavigationBar: BtnNavigation(
            isActive: currentIndex,
            onTap: (i) {
              context.read<LayoutBloc>().add(ChangeIndex(i));
            },
          ),
        );
      },
    );
  }
}
