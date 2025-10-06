import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:news_app/core/app_colors.dart';
import '../home_layout_cubit.dart';


class home_layout extends StatefulWidget {

  const home_layout({super.key});

  @override
  State<home_layout> createState() => _home_layoutState();

}

class _home_layoutState extends State<home_layout> {


  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeLayoutCubit, HomeLayoutState>(
      builder: (context, state) {
        return Scaffold(
          body:context.read<HomeLayoutCubit>().screens[state.currentIndex],
          backgroundColor: app_color.backgroundColor,
          bottomNavigationBar: BottomNavigationBar(
            backgroundColor: app_color.borderColor,
            unselectedItemColor: app_color.backgroundColor,
            selectedItemColor: app_color.titleColor,
            currentIndex:state.currentIndex,
            onTap: (index) {
              context.read<HomeLayoutCubit>().changeIndex(index);
            },
            items: [
              BottomNavigationBarItem(
                label: "home",
                activeIcon: SvgPicture.asset('assets/svg/home_active.svg'),
                icon: SvgPicture.asset('assets/svg/Vector - 0.svg'),
              ),
              BottomNavigationBarItem(
                  label: "search",
                  activeIcon: SvgPicture.asset('assets/svg/Vector - 0 (1).svg'),
                  icon: SvgPicture.asset('assets/svg/Depth 5, Frame 0.svg')),
              BottomNavigationBarItem(
                  label: "saved",
                  activeIcon: SvgPicture.asset('assets/svg/Vector - 0 (2).svg'),
                  icon: SvgPicture.asset('assets/svg/Depth 5, Frame 0 (1).svg'))
            ],
          ),

        );
      },
    );
  }
}

