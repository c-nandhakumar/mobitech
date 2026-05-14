import 'dart:convert';

import 'package:mobitech/data/services/api_service.dart';
import 'package:mobitech/domain/models/product_model.dart';
import 'package:mobitech/domain/repository/item_repository.dart';

class ItemRepositoryImpl extends ItemRepository {
  final ApiService service;
  ItemRepositoryImpl({required this.service});
  @override
  Future<List<ProductModel>?> fetchItems() async {
    try {
      final response = await service.get(endPoint: "/products");

      return (jsonDecode(response.body) as List<dynamic>)
          .map((e) => ProductModel.fromJson(e))
          .toList();
    } catch (e) {
      return null;
    }
  }
}
