import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';
import 'package:news_app/features/home/screens/home_model.dart';
import 'package:news_app/features/home/screens/home_repo.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit({required this.homeRepo}) : super(HomeInitial());
  final homerepoimpl homeRepo ;
  Future<void> getArticales ({required String query})
async{
    emit(HomeLoading());
    final Response =await homeRepo.getArticales(query: query);
    Response.fold(
        (error){
          emit(HomeFailure(error: error));
        }
    , (homeModel){
          emit(HomeSuccess(HomeModel: homeModel, title: query));
    });
}
}
