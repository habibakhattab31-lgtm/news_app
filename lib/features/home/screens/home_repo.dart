import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:news_app/features/home/screens/home_model.dart';

abstract class Homerepo{
  Future<Either<String,homeModel>>getArticales({required String query});
  Future<Either<String,homeModel>>getArticalsBySearch({required String query,required String language
  });
}

class homerepoimpl implements Homerepo{
  final Dio dio=Dio();
  Future<Either<String,homeModel>>getArticales(
      {required String query})async{
    try{
      final dynamic response =await dio.get(
          'https://newsapi.org/v2/top-headlines',
     queryParameters:{
          "q":query,
          "apiKey":"e676dc499636461a97bbd6ffee6e9bad",
          },);
      final data =homeModel.fromjson(response.data);
      return Right(data);
    }on DioException catch(e){
      debugPrint(e.message);
      return Left(e.message??"something went wrong");
      }

  }

  @override
  Future<Either<String, homeModel>> getArticalsBySearch({required String query,required String language}) async {
      try {
        final dynamic response = await dio.get(
          'https://newsapi.org/v2/everything',
          queryParameters: {
            "q": query,
            "apiKey": "e676dc499636461a97bbd6ffee6e9bad",
            "languatge":"us",
          },);
        final data = homeModel.fromjson(response.data);
        return Right(data);
      } on DioException catch (e) {
        debugPrint(e.message);
        return Left(e.message ?? "something went wrong");
      }
    }
  }

