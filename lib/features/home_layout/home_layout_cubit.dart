
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/home/screens/home_screen.dart';
import 'package:news_app/features/home_layout/sereens/home_layout_screens.dart';
import 'package:news_app/features/saved/screens/saved%20screen.dart';
import 'package:news_app/features/search/screens/search%20screen.dart';
part 'home_layout_state.dart';



class HomeLayoutCubit extends Cubit<HomeLayoutState> {
  HomeLayoutCubit() : super(HomeLayoutInitial(
      0
  ));
  List<Widget> screens =[
    home_screen(),
    search_screen(),
    saved_scrren(),
  ];
  void changeIndex(int index){
    emit(HomeLayoutInitial(index));
  }
}
