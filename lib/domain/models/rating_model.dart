import 'package:freezed_annotation/freezed_annotation.dart';

part 'rating_model.freezed.dart';
part 'rating_model.g.dart';

@freezed
abstract class RatingModel with _$RatingModel {
  const factory RatingModel({
    @Default(0.0) double rate,
    @Default(0) int count,
  }) = _RatingModel;

  factory RatingModel.fromJson(Map<String, dynamic> body) =>
      _$RatingModelFromJson(body);
}

/*
"rating": {
"rate": 3.9,
"count": 120
}

*/
