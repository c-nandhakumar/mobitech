part of 'product_bloc.dart';

@freezed
abstract class ProductEvent with _$ProductEvent {}

class FetchItemsEvent extends ProductEvent {}

class ResetErrorStateEvent extends ProductEvent {}
