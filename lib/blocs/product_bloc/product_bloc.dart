import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/product_model.dart';
import '../../services/product_service.dart';

part 'product_event.dart';
part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductService productService;

  /// Creates the bloc and starts in the loading state.
  ProductBloc({required this.productService}) : super(ProductLoading()) {
    // Fetches all products, then emits success or error.
    on<GetAllProducts>((event, emit) async {
      emit(ProductLoading());

      final result = await productService.getAllProducts();
      if (result != null) {
        emit(ProductSuceess(products: result));
      } else {
        emit(
          ProductError(
            message:
                "Failed to fetch data, check your connection and try again",
          ),
        );
      }
    });
  }
}
