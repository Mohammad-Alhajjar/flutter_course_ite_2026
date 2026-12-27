part of 'product_bloc.dart';

sealed class ProductState {}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductSuceess extends ProductState {
  final List<ProductModel> products;

  ProductSuceess({required this.products});
}

class ProductError extends ProductState {
  final String message;

  ProductError({required this.message});
}
