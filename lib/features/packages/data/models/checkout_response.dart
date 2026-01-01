/// Response model for package checkout API
class CheckoutResponse {
  final int status;
  final String message;
  final CheckoutData data;

  const CheckoutResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory CheckoutResponse.fromJson(Map<String, dynamic> json) {
    return CheckoutResponse(
      status: json['status'] as int? ?? 0,
      message: json['message'] as String? ?? '',
      data: CheckoutData.fromJson(
          json['data'] is Map<String, dynamic> ? json['data'] : {}),
    );
  }

  bool get isSuccess => status == 1;
}

/// Data container for checkout response
class CheckoutData {
  final int id;
  final String paymentType;
  final String actorType;
  final int actorId;
  final String orderType;
  final String status;
  final String actualPayment;
  final String ourCommission;
  final double employeeCommission;
  final String createdAt;
  final String updatedAt;

  const CheckoutData({
    required this.id,
    required this.paymentType,
    required this.actorType,
    required this.actorId,
    required this.orderType,
    required this.status,
    required this.actualPayment,
    required this.ourCommission,
    required this.employeeCommission,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CheckoutData.fromJson(Map<String, dynamic> json) {
    return CheckoutData(
      id: json['id'] as int? ?? 0,
      paymentType: json['payment_type'] as String? ?? '',
      actorType: json['actor_type'] as String? ?? '',
      actorId: json['actor_id'] as int? ?? 0,
      orderType: json['order_type'] as String? ?? '',
      status: json['status'] as String? ?? '',
      actualPayment: json['actual_payment'] as String? ?? '0',
      ourCommission: json['our_commission'] as String? ?? '0',
      employeeCommission: (json['employee_commission'] as num?)?.toDouble() ?? 0,
      createdAt: json['created_at'] as String? ?? '',
      updatedAt: json['updated_at'] as String? ?? '',
    );
  }

  bool get isAccepted => status == 'accepted';
}

/// Request model for package checkout
class CheckoutRequest {
  final int packageId;
  final String packageType; // monthly | yearly
  final String paymentType; // visa | cash
  final double actualPayment;
  final String? promocode;

  const CheckoutRequest({
    required this.packageId,
    required this.packageType,
    required this.paymentType,
    required this.actualPayment,
    this.promocode,
  });

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
      'package_id': packageId,
      'package_type': packageType,
      'payment_type': paymentType,
      'actual_payment': actualPayment.toString(),
    };
    if (promocode != null && promocode!.isNotEmpty) {
      map['promocode'] = promocode;
    }
    return map;
  }
}

/// Response model for promo code validation
class PromoCodeResponse {
  final int status;
  final String message;
  final PromoCodeData? data;

  const PromoCodeResponse({
    required this.status,
    required this.message,
    this.data,
  });

  factory PromoCodeResponse.fromJson(Map<String, dynamic> json) {
    return PromoCodeResponse(
      status: json['status'] as int? ?? 0,
      message: json['message'] as String? ?? '',
      data: json['data'] != null && json['data'] is Map<String, dynamic>
          ? PromoCodeData.fromJson(json['data'])
          : null,
    );
  }

  bool get isSuccess => status == 1 && data != null;
}

/// Data model for promo code
class PromoCodeData {
  final int id;
  final String title;
  final String type; // 'amount' or 'percentage'
  final double value;
  final String createdDate;
  final String createdTime;

  const PromoCodeData({
    required this.id,
    required this.title,
    required this.type,
    required this.value,
    required this.createdDate,
    required this.createdTime,
  });

  factory PromoCodeData.fromJson(Map<String, dynamic> json) {
    return PromoCodeData(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      type: json['type'] as String? ?? 'amount',
      value: double.tryParse(json['value']?.toString() ?? '0') ?? 0,
      createdDate: json['created_date'] as String? ?? '',
      createdTime: json['created_time'] as String? ?? '',
    );
  }

  /// Check if discount is percentage based
  bool get isPercentage => type == 'percentage';

  /// Check if discount is fixed amount
  bool get isAmount => type == 'amount';

  /// Calculate discount for a given price
  double calculateDiscount(double originalPrice) {
    if (isPercentage) {
      return (originalPrice * value / 100).clamp(0, originalPrice);
    } else {
      return value.clamp(0, originalPrice);
    }
  }

  /// Calculate final price after discount
  double calculateFinalPrice(double originalPrice) {
    return (originalPrice - calculateDiscount(originalPrice)).clamp(0, double.infinity);
  }
}

/// Request model for promo code validation
class PromoCodeRequest {
  final String title;
  final int packageId;
  final String packageDuration; // 'monthly' or 'yearly'

  const PromoCodeRequest({
    required this.title,
    required this.packageId,
    required this.packageDuration,
  });

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'package_id': packageId,
      'package_duration': packageDuration,
    };
  }
}
