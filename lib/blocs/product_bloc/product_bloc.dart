import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/i18n/local_keys.dart';
import '../../models/product_model.dart';
import '../../services/product_service.dart';

part 'product_event.dart';
part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  ProductService productService = ProductService();
  ProductBloc() : super(ProductInitial()) {
    on<GetProductsEvent>((event, emit) async {
      emit(ProductLoading());
      List<ProductModel>? result = await productService.getAll();
      if (result != null) {
        emit(ProductSuccess(products: result));
      } else {
        emit(
          ProductFailure(
            failureMessage: LocalKeys.getAllDataFailureMessage,
          ),
        );
      }
    });
  }
}
