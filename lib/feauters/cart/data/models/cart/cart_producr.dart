import 'package:equatable/equatable.dart';

class CartProduct extends Equatable {
  final int? productId;
  final int? quantity;

  const CartProduct({this.productId, this.quantity});

  factory CartProduct.fromJson(Map<String, dynamic> json) => CartProduct(
    productId: json['productId'] as int?,
    quantity: json['quantity'] as int?,
  );

  Map<String, dynamic> toJson() => {
    'productId': productId,
    'quantity': quantity,
  };

  @override
  List<Object?> get props => [productId, quantity];
}
