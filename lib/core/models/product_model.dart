class ProductModel {
  final String id;
  final String name; // اسم المنتج (مثلاً: شيش طاووق مجمد)
  final double pricePerBox; // سعر الكرتونة أو الشكارة بالكامل
  final double? oldPricePerBox; // السعر القديم للكرتونة لو عليه خصم (للشطب)
  final String imageUrl; // رابط أو مسار صورة المنتج
  final String unitType; // نوع الوحدة الكبيرة (كرتونة / شكارة / بالتة)
  final int piecesPerBox; // الكرتونة جواها كم قطعة أو كيس؟ (عشان الحسبة للمحل)
  final double
  totalWeightKg; // الوزن الإجمالي للكرتونة بالكيلو (مهم لحساب شحن عربية النقل)
  final int
  minOrderQty; // الحد الأدنى للطلب (MOQ) - المحل ميقدرش يطلب أقل من كدا
  final int stockAvailable; // الكمية المتاحة في مخزن التاجر حالياً

  ProductModel({
    required this.id,
    required this.name,
    required this.pricePerBox,
    this.oldPricePerBox,
    required this.imageUrl,
    required this.unitType,
    required this.piecesPerBox,
    required this.totalWeightKg,
    this.minOrderQty = 1, // افتراضيّاً كرتونة واحدة لو متحددش غير كدا
    required this.stockAvailable,
  });

  // 1. تحويل الـ JSON الجاي من الـ API إلى Object مع تأمين أنواع البيانات
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as String,
      name: json['name'] as String,
      pricePerBox: (json['price_per_box'] as num).toDouble(),
      oldPricePerBox: json['old_price_per_box'] != null
          ? (json['old_price_per_box'] as num).toDouble()
          : null,
      imageUrl: json['image_url'] as String,
      unitType: json['unit_type'] as String? ?? 'كرتونة',
      piecesPerBox: json['pieces_per_box'] as int? ?? 1,
      totalWeightKg: (json['total_weight_kg'] as num? ?? 0.0).toDouble(),
      minOrderQty: json['min_order_qty'] as int? ?? 1,
      stockAvailable: json['stock_available'] as int? ?? 0,
    );
  }

  // 2. تحويل الـ Object إلى JSON لو هتبعت طلبية (Order) أو داتا للسيرفر
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price_per_box': pricePerBox,
      'old_price_per_box': oldPricePerBox,
      'image_url': imageUrl,
      'unit_type': unitType,
      'pieces_per_box': piecesPerBox,
      'total_weight_kg': totalWeightKg,
      'min_order_qty': minOrderQty,
      'stock_available': stockAvailable,
    };
  }

  // قائمة تجريبية للمنتجات الفردية (Products Dummy Data) لزوم فرش الـ GridView في الـ UI
  static List<ProductModel> dummyProducts = [
    ProductModel(
      id: "p1",
      name: "كفتة حاتي بلدي - كرتونة مجمدات جاهزة",
      pricePerBox: 1800.0,
      oldPricePerBox: 2100.0,
      imageUrl:
          "assets/images/kofta.png", // أو اسم الأست من الـ AssetsManager بتاعك
      unitType: "كرتونة",
      piecesPerBox: 10, // الكرتونة فيها 10 أكياس (وزن الكيس كيلو)
      totalWeightKg: 10.0,
      minOrderQty: 3, // المحل لازم يطلب 3 كراتين كحد أدنى
      stockAvailable: 40,
    ),
    ProductModel(
      id: "p2",
      name: "برجر بقري جامبو - كرتونة للمطاعم",
      pricePerBox: 1450.0,
      imageUrl: "assets/images/burger.png",
      unitType: "كرتونة",
      piecesPerBox: 24, // الكرتونة فيها 24 علبة برجر
      totalWeightKg: 12.0,
      minOrderQty: 2, // أقل طلب كرتونتين
      stockAvailable: 8, // الكمية محدودة في المخزن
    ),
  ];
}
