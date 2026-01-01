import 'currency_model.dart';
import 'property_details_model.dart';

class OfferModel {
  final int id;
  final String name;
  final String phone;
  final String email;
  final String offer;
  final CurrencyModel currency;
  final String offerType;
  final String convertToLead;
  final PropertyDetailsModel propertyDetails;

  OfferModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.offer,
    required this.currency,
    required this.offerType,
    required this.convertToLead,
    required this.propertyDetails,
  });

  factory OfferModel.fromJson(Map<String, dynamic> json) {
    // Handle both 'currency' and 'currency_details' keys from API
    final currencyData = json['currency'] ?? json['currency_details'] ?? {};
    
    return OfferModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'] ?? '',
      offer: json['offer']?.toString() ?? '0',
      currency: CurrencyModel.fromJson(currencyData is Map<String, dynamic> ? currencyData : {}),
      offerType: json['offer_type'] ?? '',
      convertToLead: json['convert_to_lead'] ?? 'no',
      propertyDetails: PropertyDetailsModel.fromJson(
        json['property_details'] ?? {},
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'email': email,
      'offer': offer,
      'currency': currency.toJson(),
      'offer_type': offerType,
      'convert_to_lead': convertToLead,
      'property_details': propertyDetails.toJson(),
    };
  }
}
