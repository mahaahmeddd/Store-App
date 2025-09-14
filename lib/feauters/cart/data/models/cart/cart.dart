import 'package:equatable/equatable.dart';

import 'cart_producr.dart';

class Cart extends Equatable {
  final int? id;
  final int? userId;
  final DateTime? date;
  final List<CartProduct>? products;
  final int? v;

  const Cart({this.id, this.userId, this.date, this.products, this.v});

  factory Cart.fromJson(Map<String, dynamic> json) => Cart(
    id: json['id'] as int?,
    userId: json['userId'] as int?,
    date: json['date'] == null ? null : DateTime.parse(json['date'] as String),
    products: (json['products'] as List<dynamic>?)
        ?.map((e) => CartProduct.fromJson(e as Map<String, dynamic>))
        .toList(),
    v: json['__v'] as int?,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'date': date?.toIso8601String(),
    'products': products?.map((e) => e.toJson()).toList(),
    '__v': v,
  };

  @override
  List<Object?> get props => [id, userId, date, products, v];
}
