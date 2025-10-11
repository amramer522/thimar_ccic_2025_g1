part of 'cubit.dart';

class ProductsData {
  late final List<ProductModel> list;
  late final int userCartCount;
  late final num maxPrice;
  late final num minPrice;

  ProductsData.fromJson(Map<String, dynamic> json) {
    list = List.from(json['data'] ?? []).map((e) => ProductModel.fromJson(e)).toList();
    userCartCount = json['user_cart_count'] ?? 0;
    maxPrice = json['max_price'] ?? 0;
    minPrice = json['min_price'] ?? 0;
  }
}

class ProductModel {
  late final int categoryId;
  late final int id;
  late final String title;
  late final String description;
  late final String code;
  late final num priceBeforeDiscount;
  late final num priceAfterDiscount;
  late final num discount;
  late final num amount;
  late final bool isActive;
  late final bool isFavorite;
  late final Unit unit;
  late final List<ImageModel> images;
  late final String image;

  ProductModel.fromJson(Map<String, dynamic> json) {
    categoryId = json['category_id'] ?? 0;
    id = json['id'] ?? 0;
    title = json['title'] ?? "";
    description = json['description'] ?? "";
    code = json['code'] ?? "";
    priceBeforeDiscount = json['price_before_discount'] ?? 0;
    priceAfterDiscount = json['price'] ?? 0;
    discount = json['discount'] ?? 0;
    amount = json['amount'] ?? 0;
    isActive = json['is_active'] == 1;
    isFavorite = json['is_favorite'] ?? false;
    unit = Unit.fromJson(json['unit'] ?? {});
    images = List.from(json['images'] ?? []).map((e) => ImageModel.fromJson(e)).toList();
    image = json['main_image'] ?? "";
  }
}

class Unit {
  late final int id;
  late final String name;
  late final String type;

  Unit.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    name = json['name'] ?? "";
    type = json['type'] ?? "";
  }
}

class ImageModel {
  late final String name;
  late final String url;

  ImageModel.fromJson(Map<String, dynamic> json) {
    name = json['name'] ?? "";
    url = json['url'] ?? "";
  }
}
