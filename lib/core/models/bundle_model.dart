import 'package:al_karam_freezables/core/routes_manager/assets_manager.dart';
import 'product_model.dart'; 

class BundleModel {
  final String id;
  final String title; 
  final String? description; 
  final String imageUrl; 
  final double price; 
  final double? oldPrice; 
  final List<ProductModel> products; 
  final bool isAvailable; 

  BundleModel({
    required this.id,
    required this.title,
    this.description,
    required this.imageUrl,
    required this.price,
    this.oldPrice,
    required this.products,
    this.isAvailable = true,
  });

  factory BundleModel.fromJson(Map<String, dynamic> json) {
    return BundleModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      imageUrl: json['image_url'] as String,
      price: (json['price'] as num).toDouble(),
      oldPrice: json['old_price'] != null ? (json['old_price'] as num).toDouble() : null,
      products: (json['products'] as List<dynamic>?)
              ?.map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
              .toList() ?? [],
      isAvailable: json['is_available'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'image_url': imageUrl,
      'price': price,
      'old_price': oldPrice,
      'products': products.map((e) => e.toJson()).toList(),
      'is_available': isAvailable,
    };
  }

  // الـ Dummy Data المعدلة لتناسب تاجر جملة بيبيع بالكرتونة
  static List<BundleModel> dummyBundles = [
    BundleModel(
      id: "b1",
      title: "عرض سوبر للمطاعم: 5 كرتونة مفروم + كرتونة سجق مجاناً",
      description:
          "عرض خاص بأصحاب المحلات والمطاعم: اشتري 5 كراتين لحم مفروم مجمد (وزن الكرتونة 10 كيلو) واحصل على كرتونة سجق شرقي مجاناً بالكامل للتوفير في التكلفة.",
      imageUrl: ImageAssets.bundle1, 
      price: 6250.0,    // سعر الـ 5 كراتين مفروم جملة بعد الخصم
      oldPrice: 7750.0, // السعر الإجمالي الأصلي بالكرتونة قبل العرض والشطب
      isAvailable: true,
      products: [
        // المنتجات هنا برضه لازم تكون متعرفة بسعر الكرتونة في الـ ProductModel بتاعك
        ProductModel(
          id: "p1",
          name: "لحم مفروم مجمد (كرتونة 10 كجم)",
          pricePerBox: 1250.0, // سعر الكرتونة الواحدة
          imageUrl: ImageAssets.mincedBeef,
          unitType: "كرتونة",
          piecesPerBox: 20, // الكرتونة فيها 20 كيس لنصف الكيلو مثلاً
          totalWeightKg: 10.0,
          stockAvailable: 45,
        ),
        ProductModel(
          id: "p2",
          name: "سجق شرقي فاخر (كرتونة 10 كجم) - هدية العرض",
          pricePerBox: 1500.0, 
          imageUrl: ImageAssets.sausages,
          unitType: "كرتونة",
          piecesPerBox: 10, // 10 أكياس وزن كيلو
          totalWeightKg: 10.0,
          stockAvailable: 20,
        ),
      ],
    ),
  ];
}