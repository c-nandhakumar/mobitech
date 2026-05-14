import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:meta/meta.dart';
import 'package:mobitech/domain/models/product_model.dart';
import 'package:mobitech/domain/repository/item_repository.dart';

part 'product_event.dart';
part 'product_state.dart';

part 'product_bloc.freezed.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ItemRepository itemRepository;
  ProductBloc({required this.itemRepository})
    : super(ProductState(isLoading: true)) {
    on<FetchItemsEvent>((event, emit) async {
      emit(state.copyWith(isLoading: true));
      final items = await itemRepository.fetchItems();

      if (items != null) {
        emit(state.copyWith(isLoading: false, products: items));
      } else {
        emit(state.copyWith(isLoading: false, showError: true));
      }
    });

    on<ResetErrorStateEvent>((event, emit) {
      emit(state.copyWith(showError: false));
    });
  }
}
