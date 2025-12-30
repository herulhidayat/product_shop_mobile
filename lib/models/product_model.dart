class ProductModel {
  const ProductModel({
    required this.id,
    required this.name,
    this.category,
    this.description,
    this.price = 0.0,
    this.stock = 0,
    this.suffix,
    required this.status,
    required this.thinningCount,
    required this.image,
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String name;
  final String? category;
  final String? description;
  final double price;
  final int stock;
  final String? suffix;
  final bool status;
  final int thinningCount;
  final List<String> image;
  final String? createdAt;
  final String? updatedAt;

  static final Object _unset = Object();

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    final name = json['name'];
    final status = json['status'];
    final thinning = json['thinning_count'];
    final image = json['image'];

    if (id == null ||
        name == null ||
        status == null ||
        thinning == null ||
        image == null) {
      throw const FormatException('Missing required product fields.');
    }

    return ProductModel(
      id: id.toString(),
      name: name.toString(),
      category: json['category']?.toString(),
      description: json['description']?.toString(),
      price: _parsePrice(json['price']),
      stock: _parseInt(json['stock']),
      suffix: json['suffix']?.toString(),
      status: _parseStatus(status),
      thinningCount: _parseInt(thinning),
      image: _parseImageList(image),
      createdAt: json['created_at']?.toString(),
      updatedAt: json['updated_at']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'category': category,
      'description': description,
      'price': price,
      'stock': stock,
      'suffix': suffix,
      'status': status,
      'thinning_count': thinningCount,
      'image': image,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  ProductModel copyWith({
    String? id,
    String? name,
    Object? category,
    Object? description,
    double? price,
    int? stock,
    Object? suffix,
    bool? status,
    int? thinningCount,
    List<String>? image,
    Object? createdAt,
    Object? updatedAt,
  }) {
    return ProductModel(
      id: id ?? this.id,
      name: name ?? this.name,
      category:
          identical(category, _unset) ? this.category : category as String?,
      description: identical(description, _unset)
          ? this.description
          : description as String?,
      price: price ?? this.price,
      stock: stock ?? this.stock,
      suffix: identical(suffix, _unset) ? this.suffix : suffix as String?,
      status: status ?? this.status,
      thinningCount: thinningCount ?? this.thinningCount,
      image: image ?? List<String>.from(this.image),
      createdAt:
          identical(createdAt, _unset) ? this.createdAt : createdAt as String?,
      updatedAt:
          identical(updatedAt, _unset) ? this.updatedAt : updatedAt as String?,
    );
  }

  static double _parsePrice(dynamic value) {
    if (value == null) {
      return 0.0;
    }

    if (value is num) {
      return value.toDouble();
    }

    if (value is String) {
      final parsed = double.tryParse(value);
      if (parsed != null) {
        return parsed;
      }
    }

    return 0.0;
  }

  static int _parseInt(dynamic value) {
    if (value == null) {
      return 0;
    }

    if (value is num) {
      return value.toInt();
    }

    if (value is String) {
      final parsed = int.tryParse(value);
      if (parsed != null) {
        return parsed;
      }
    }

    return 0;
  }

  static bool _parseStatus(dynamic value) {
    if (value is bool) {
      return value;
    }

    if (value is num) {
      return value != 0;
    }

    if (value is String) {
      final lowerValue = value.toLowerCase();
      if (lowerValue == 'true' || lowerValue == '1') {
        return true;
      }
      if (lowerValue == 'false' || lowerValue == '0') {
        return false;
      }
    }

    return false;
  }

  static List<String> _parseImageList(dynamic value) {
    if (value is List) {
      return value.map((dynamic item) => item.toString()).toList();
    }

    return const <String>[];
  }
}
