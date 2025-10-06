part of 'search_cubit.dart';
sealed class SearchState {}

final class SearchInitial extends SearchState {}
final class SearchLoading extends SearchState {}
final class SearchSuccess extends SearchState {
  final homeModel HomeModel;

  SearchSuccess({required this.HomeModel});
}
final class SearchFailure extends SearchState {
  final String error;

  SearchFailure({required this.error});
}