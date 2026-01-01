import 'dart:io';

class RegisterRequestModel {
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String password;
  final String passwordConfirmation;
  final String birthday; // Format: YYYY-MM-DD
  final String gender; // male | female
  final String type; // user | developer | broker
  final String createdFrom; // web | android | ios
  final String lang; // en | ar
  final int countryId;
  final int? cityId;
  final String? zipCode; // Phone country code (e.g., +20)
  
  // Company fields (optional - only for company accounts)
  final String? companyNameEn;
  final String? companyNameAr;
  final String? companyEmail;
  final String? companyPhone;
  final String? companyBioEn;
  final String? companyBioAr;
  final File? logo;
  final File? profileImage;
  final String? companyZipCode;

  RegisterRequestModel({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.password,
    required this.passwordConfirmation,
    required this.birthday,
    required this.gender,
    required this.type,
    required this.createdFrom,
    required this.lang,
    required this.countryId,
    this.cityId,
    this.zipCode,
    this.companyNameEn,
    this.companyNameAr,
    this.companyEmail,
    this.companyPhone,
    this.companyBioEn,
    this.companyBioAr,
    this.logo,
    this.profileImage,
    this.companyZipCode,
  });

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'phone': phone,
      'password': password,
      'password_confirmation': passwordConfirmation,
      'birthday': birthday,
      'gender': gender,
      'type': type,
      'created_from': createdFrom,
      'lang': lang,
      'country': countryId,
    };

    // Add optional fields if they exist
    if (cityId != null) map['city'] = cityId;
    if (zipCode != null) map['zip_code'] = zipCode;
    if (companyNameEn != null) map['company_name_en'] = companyNameEn;
    if (companyNameAr != null) map['company_name_ar'] = companyNameAr;
    if (companyEmail != null) map['company_email'] = companyEmail;
    if (companyPhone != null) map['company_phone'] = companyPhone;
    if (companyBioEn != null) map['company_bio_en'] = companyBioEn;
    if (companyBioAr != null) map['company_bio_ar'] = companyBioAr;
    if (companyZipCode != null) map['company_zip_code'] = companyZipCode;

    return map;
  }

  // For multipart/form-data (when uploading images)
  Map<String, dynamic> toFormData() {
    final map = toJson();
    // Images will be added separately in the repository
    return map;
  }
}
