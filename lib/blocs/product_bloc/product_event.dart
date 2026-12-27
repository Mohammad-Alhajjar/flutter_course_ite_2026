part of 'product_bloc.dart';

sealed class ProductEvent {
  const ProductEvent();
}

class GetAllProducts extends ProductEvent {}
