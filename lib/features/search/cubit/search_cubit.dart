import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';
import 'package:news_app/features/home/screens/home_model.dart';
import 'package:news_app/features/home/screens/home_repo.dart';

import '../../home/screens/cubit/home_cubit.dart';

part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit({required this.homeRepo}) : super(SearchInitial());
  final homerepoimpl homeRepo ;
  Future<void> getArticalsBySearch ({required String query,required String language})
async{
    emit(SearchLoading());
    final Response =await homeRepo.getArticalsBySearch
      (query: query, language: 'er');
    Response.fold(
        (error){
          emit(SearchFailure(error: error));
        }
    , (homeModel){
          emit(SearchSuccess(HomeModel: homeModel));
    });
}
}
