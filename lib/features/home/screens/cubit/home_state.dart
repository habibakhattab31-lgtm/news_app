part of 'home_cubit.dart';
sealed class HomeState {}

final class HomeInitial extends HomeState {}
final class HomeLoading extends HomeState {}
final class HomeSuccess extends HomeState {
  final homeModel HomeModel;
  final String title;

  HomeSuccess({required this.HomeModel,required this.title});
}
final class HomeFailure extends HomeState {
  final String error;

  HomeFailure({required this.error});
}