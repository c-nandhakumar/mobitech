import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mobitech/domain/models/rating_model.dart';

part 'product_model.freezed.dart';
part 'product_model.g.dart';

@freezed
abstract class ProductModel with _$ProductModel {
  factory ProductModel({
    @Default(0) int id,
    @Default("") String title,
    @Default(0.0) double price,
    @Default("") String description,
    @Default("") String category,
    @Default("") String image,
    @Default(RatingModel()) RatingModel rating,
  }) = _ProductModel;

  factory ProductModel.fromJson(Map<String, dynamic> body) =>
      _$ProductModelFromJson(body);
}

/*{
"id": 1,
"title": "Fjallraven - Foldsack No. 1 Backpack, Fits 15 Laptops",
"price": 109.95,
"description": "Your perfect pack for everyday use and walks in the forest.
Stash your laptop (up to 15 inches) in the padded sleeve, your everyday",
"category": "men's clothing",
"image": "https://fakestoreapi.com/img/81fPKd-2AYL._AC_SL1500_t.png",
"rating": {
"rate": 3.9,
"count": 120
}
} */
