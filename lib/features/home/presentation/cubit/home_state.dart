part of 'home_cubit.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final PaginatedCategoriesModel categories;
  final PaginatedProductsModel products;

  HomeLoaded({required this.categories, required this.products});
}

class HomeFailure extends HomeState {
  final String message;
  HomeFailure(this.message);
}
