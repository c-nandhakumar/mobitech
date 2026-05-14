import 'package:mobitech/domain/models/product_model.dart';

abstract class ItemRepository {
  Future<List<ProductModel>?> fetchItems() {
    throw Exception("Method not implemented");
  }
}
