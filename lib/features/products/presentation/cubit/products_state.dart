part of 'products_cubit.dart';

abstract class ProductsState extends Equatable {
  const ProductsState();

  @override
  List<Object> get props => [];
}

class ProductsInitial extends ProductsState {}

class ProductsLoading extends ProductsState {}

class ProductsFailure extends ProductsState {
  final String message;
  const ProductsFailure(this.message);
  @override
  List<Object> get props => [message];
}

class ProductsLoaded extends ProductsState {
  final List<ProductItemModel> products;
  final int page;
  final int totalCount;
  const ProductsLoaded(this.products, this.page, this.totalCount);
  @override
  List<Object> get props => [products, page, totalCount];
}
