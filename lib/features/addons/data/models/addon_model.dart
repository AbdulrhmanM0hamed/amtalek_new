/// Model for addon item from API
class AddonModel {
  final int id;
  final String name;
  final String price;

  AddonModel({
    required this.id,
    required this.name,
    required this.price,
  });

  factory AddonModel.fromJson(Map<String, dynamic> json) {
    return AddonModel(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      price: json['price'] as String? ?? '0',
    );
  }

  double get priceDouble => double.tryParse(price) ?? 0.0;
}

/// Response model for get addons API
class AddonsResponse {
  final int status;
  final String message;
  final List<AddonModel> data;

  AddonsResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory AddonsResponse.fromJson(Map<String, dynamic> json) {
    final dataList = json['data']?['data'] as List<dynamic>? ?? [];
    return AddonsResponse(
      status: json['status'] as int? ?? 0,
      message: json['message'] as String? ?? '',
      data: dataList.map((e) => AddonModel.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }
}

/// Model for addon checkout request
class AddonCheckoutRequest {
  final List<AddonCartItem> addons;
  final double actualPayment;
  final String paymentType; // cash | visa

  AddonCheckoutRequest({
    required this.addons,
    required this.actualPayment,
    required this.paymentType,
  });

  Map<String, dynamic> toJson() {
    return {
      'addons': addons.map((e) => e.toJson()).toList(),
      'actual_payment': actualPayment,
      'payment_type': paymentType,
    };
  }
}

/// Model for addon cart item
class AddonCartItem {
  final int id;
  int quantity;

  AddonCartItem({
    required this.id,
    required this.quantity,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'quantity': quantity,
    };
  }
}
