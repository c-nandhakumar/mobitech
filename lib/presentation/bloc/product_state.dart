part of 'product_bloc.dart';

@freezed
abstract class ProductState with _$ProductState {
  const factory ProductState({
    @Default(false) bool isLoading,
    @Default([]) List<ProductModel> products,
    @Default(false) bool showError,
  }) = _ProductState;
}
