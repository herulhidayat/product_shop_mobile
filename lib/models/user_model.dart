class UserModel {
  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.password = '',
    this.status = true,
    this.image,
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String name;
  final String email;
  final String? phone;
  final String password;
  final bool status;
  final String? image;
  final String? createdAt;
  final String? updatedAt;

  static final Object _unset = Object();

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    final name = json['name'];
    final email = json['email'];

    if (id == null || name == null || email == null) {
      throw const FormatException('Missing required user fields.');
    }

    return UserModel(
      id: id.toString(),
      name: name.toString(),
      email: email.toString(),
      phone: json['phone']?.toString(),
      password: json['password']?.toString() ?? '',
      status: _parseStatus(json['status']),
      image: json['image']?.toString(),
      createdAt: json['created_at']?.toString(),
      updatedAt: json['updated_at']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'password': password,
      'status': status,
      'image': image,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    Object? phone,
    String? password,
    bool? status,
    Object? image,
    Object? createdAt,
    Object? updatedAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: identical(phone, _unset) ? this.phone : phone as String?,
      password: password ?? this.password,
      status: status ?? this.status,
      image: identical(image, _unset) ? this.image : image as String?,
      createdAt:
          identical(createdAt, _unset) ? this.createdAt : createdAt as String?,
      updatedAt:
          identical(updatedAt, _unset) ? this.updatedAt : updatedAt as String?,
    );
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

    return true;
  }
}
