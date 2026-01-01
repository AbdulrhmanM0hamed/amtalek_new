import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../../../core/utils/theme/app_colors.dart';
import '../../../../../core/utils/constant/styles_manger.dart';
import '../../../../../core/utils/constant/font_manger.dart';
import '../../../../../generated/app_localizations.dart';
import '../../../data/models/submit_property_form_data.dart';
import '../../cubit/submit_property_cubit.dart';
import '../map_location_picker.dart';

class DetailsStep extends StatefulWidget {
  final SubmitPropertyFormData formData;

  const DetailsStep({super.key, required this.formData});

  @override
  State<DetailsStep> createState() => _DetailsStepState();
}

class _DetailsStepState extends State<DetailsStep> {
  late TextEditingController _titleEnController;
  late TextEditingController _titleArController;
  late TextEditingController _addressEnController;
  late TextEditingController _addressArController;
  late TextEditingController _descriptionEnController;
  late TextEditingController _descriptionArController;
  late TextEditingController _videoUrlController;
  late TextEditingController _locationIframeController;
  
  // Store selected location coordinates
  LatLng? _selectedLocation;
  
  // Validation error messages
  final Map<String, String?> _validationErrors = {};

  // Check if text contains Arabic characters
  bool _containsArabic(String text) {
    // Arabic Unicode range: \u0600-\u06FF (Arabic), \u0750-\u077F (Arabic Supplement)
    final arabicRegex = RegExp(r'[\u0600-\u06FF\u0750-\u077F]');
    return arabicRegex.hasMatch(text);
  }

  // Check if text contains English characters
  bool _containsEnglish(String text) {
    final englishRegex = RegExp(r'[a-zA-Z]');
    return englishRegex.hasMatch(text);
  }

  // Validate Arabic field - should not contain English letters + length validation
  String? _validateArabicField(String? value, String fieldKey) {
    if (value == null || value.isEmpty) return null;
    final locale = Localizations.localeOf(context).languageCode;
    
    // Check language
    if (_containsEnglish(value)) {
      return locale == 'ar' 
          ? 'هذا الحقل يقبل اللغة العربية فقط'
          : 'This field accepts Arabic only';
    }
    
    // Check length based on field type
    return _validateLength(value, fieldKey, locale);
  }

  // Validate English field - should not contain Arabic letters + length validation
  String? _validateEnglishField(String? value, String fieldKey) {
    if (value == null || value.isEmpty) return null;
    final locale = Localizations.localeOf(context).languageCode;
    
    // Check language
    if (_containsArabic(value)) {
      return locale == 'ar' 
          ? 'هذا الحقل يقبل اللغة الإنجليزية فقط'
          : 'This field accepts English only';
    }
    
    // Check length based on field type
    return _validateLength(value, fieldKey, locale);
  }

  // Validate length based on field type
  String? _validateLength(String value, String fieldKey, String locale) {
    final length = value.trim().length;
    
    // Title fields: 5-100 characters
    if (fieldKey.contains('title')) {
      if (length < 5) {
        return locale == 'ar' 
            ? 'العنوان يجب أن يكون 5 أحرف على الأقل'
            : 'Title must be at least 5 characters';
      }
      if (length > 100) {
        return locale == 'ar' 
            ? 'العنوان يجب ألا يتجاوز 100 حرف'
            : 'Title must not exceed 100 characters';
      }
    }
    
    // Address fields: 5-200 characters
    if (fieldKey.contains('address')) {
      if (length < 5) {
        return locale == 'ar' 
            ? 'العنوان يجب أن يكون 5 أحرف على الأقل'
            : 'Address must be at least 5 characters';
      }
      if (length > 200) {
        return locale == 'ar' 
            ? 'العنوان يجب ألا يتجاوز 200 حرف'
            : 'Address must not exceed 200 characters';
      }
    }
    
    // Description fields: 20-2000 characters
    if (fieldKey.contains('description')) {
      if (length < 20) {
        return locale == 'ar' 
            ? 'الوصف يجب أن يكون 20 حرف على الأقل'
            : 'Description must be at least 20 characters';
      }
      if (length > 2000) {
        return locale == 'ar' 
            ? 'الوصف يجب ألا يتجاوز 2000 حرف'
            : 'Description must not exceed 2000 characters';
      }
    }
    
    return null;
  }

  @override
  void initState() {
    super.initState();
    _titleEnController = TextEditingController(text: widget.formData.titleEn);
    _titleArController = TextEditingController(text: widget.formData.titleAr);
    _addressEnController = TextEditingController(
      text: widget.formData.addressEn,
    );
    _addressArController = TextEditingController(
      text: widget.formData.addressAr,
    );
    _descriptionEnController = TextEditingController(
      text: widget.formData.descriptionEn,
    );
    _descriptionArController = TextEditingController(
      text: widget.formData.descriptionAr,
    );
    _videoUrlController = TextEditingController(
      text: widget.formData.videoUrl ?? '',
    );
    _locationIframeController = TextEditingController(
      text: widget.formData.locationIframe ?? '',
    );
  }

  @override
  void dispose() {
    _titleEnController.dispose();
    _titleArController.dispose();
    _addressEnController.dispose();
    _addressArController.dispose();
    _descriptionEnController.dispose();
    _descriptionArController.dispose();
    _videoUrlController.dispose();
    _locationIframeController.dispose();
    super.dispose();
  }

  void _updateDetails() {
    context.read<SubmitPropertyCubit>().updateDetails(
      titleEn: _titleEnController.text,
      titleAr: _titleArController.text,
      addressEn: _addressEnController.text,
      addressAr: _addressArController.text,
      descriptionEn: _descriptionEnController.text,
      descriptionAr: _descriptionArController.text,
      videoUrl: _videoUrlController.text.isEmpty
          ? null
          : _videoUrlController.text,
      locationIframe: _locationIframeController.text.isEmpty
          ? null
          : _locationIframeController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.property_details,
            style: getBoldStyle(
              fontSize: FontSize.size18,
              fontFamily: FontConstant.cairo,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.property_details_desc,
            style: getRegularStyle(
              fontSize: FontSize.size14,
              fontFamily: FontConstant.cairo,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 24),

          // Title Arabic
          _buildTextField(
            controller: _titleArController,
            label: l10n.title_ar,
            hint: l10n.enter_title_ar,
            fieldKey: 'titleAr',
            isArabic: true,
            onChanged: (_) => _updateDetails(),
          ),
          const SizedBox(height: 16),
          // Title English
          _buildTextField(
            controller: _titleEnController,
            label: l10n.title_en,
            hint: l10n.enter_title_en,
            fieldKey: 'titleEn',
            isArabic: false,
            onChanged: (_) => _updateDetails(),
          ),
          const SizedBox(height: 16),
          // Address Arabic
          _buildTextField(
            controller: _addressArController,
            label: l10n.address_ar,
            hint: l10n.enter_address_ar,
            fieldKey: 'addressAr',
            isArabic: true,
            onChanged: (_) => _updateDetails(),
          ),
          const SizedBox(height: 16),
          // Address English
          _buildTextField(
            controller: _addressEnController,
            label: l10n.address_en,
            hint: l10n.enter_address_en,
            fieldKey: 'addressEn',
            isArabic: false,
            onChanged: (_) => _updateDetails(),
          ),
          const SizedBox(height: 16),

          // Description Arabic
          _buildTextField(
            controller: _descriptionArController,
            label: l10n.description_ar,
            hint: l10n.enter_description_ar,
            fieldKey: 'descriptionAr',
            maxLines: 4,
            isArabic: true,
            onChanged: (_) => _updateDetails(),
          ),
          const SizedBox(height: 16),
          // Description English
          _buildTextField(
            controller: _descriptionEnController,
            label: l10n.description_en,
            hint: l10n.enter_description_en,
            fieldKey: 'descriptionEn',
            maxLines: 4,
            isArabic: false,
            onChanged: (_) => _updateDetails(),
          ),
          const SizedBox(height: 16),
          // Video URL (Optional)
          _buildTextField(
            controller: _videoUrlController,
            label: l10n.video_url,
            hint: l10n.enter_video_url,
            fieldKey: 'videoUrl',
            isOptional: true,
            onChanged: (_) => _updateDetails(),
          ),
          const SizedBox(height: 16),

          // Location from Map (Optional)
          _buildLocationPicker(l10n),
        ],
      ),
    );
  }

  Widget _buildLocationPicker(AppLocalizations l10n) {
    final hasLocation = _locationIframeController.text.isNotEmpty && _selectedLocation != null;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              l10n.location_iframe,
              style: getMediumStyle(
                fontSize: FontSize.size14,
                fontFamily: FontConstant.cairo,
                color: AppColors.textPrimary,
              ),
            ),
            Text(
              ' (${l10n.optional})',
              style: getRegularStyle(
                fontSize: FontSize.size12,
                fontFamily: FontConstant.cairo,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        
        // Map picker button
        GestureDetector(
          onTap: () => _openMapPicker(),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: hasLocation ? AppColors.primary.withValues(alpha:0.05) : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: hasLocation ? AppColors.primary : AppColors.borderColor,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: hasLocation 
                        ? AppColors.primary.withValues(alpha:0.1) 
                        : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    hasLocation ? Icons.location_on : Icons.add_location_alt_outlined,
                    color: hasLocation ? AppColors.primary : AppColors.textSecondary,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        hasLocation 
                            ? l10n.location_selected
                            : l10n.select_location_from_map,
                        style: getMediumStyle(
                          fontSize: FontSize.size14,
                          fontFamily: FontConstant.cairo,
                          color: hasLocation ? AppColors.primary : AppColors.textPrimary,
                        ),
                      ),
                      if (hasLocation)
                        Text(
                          l10n.tap_to_change_location,
                          style: getRegularStyle(
                            fontSize: FontSize.size12,
                            fontFamily: FontConstant.cairo,
                            color: AppColors.textSecondary,
                          ),
                        )
                      else
                        Text(
                          l10n.tap_to_open_map,
                          style: getRegularStyle(
                            fontSize: FontSize.size12,
                            fontFamily: FontConstant.cairo,
                            color: AppColors.textSecondary,
                          ),
                        ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: hasLocation ? AppColors.primary : AppColors.textSecondary,
                ),
              ],
            ),
          ),
        ),
        
        // Show mini map preview when location is selected
        if (hasLocation && _selectedLocation != null) ...[
          const SizedBox(height: 12),
          _buildMiniMapPreview(l10n),
        ],
        
        // Clear location button
        if (hasLocation) ...[
          const SizedBox(height: 8),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton.icon(
              onPressed: () {
                setState(() {
                  _locationIframeController.clear();
                  _selectedLocation = null;
                });
                _updateDetails();
              },
              icon: const Icon(Icons.close, size: 18),
              label: Text(
                l10n.remove_location,
                style: getRegularStyle(
                  fontSize: FontSize.size12,
                  fontFamily: FontConstant.cairo,
                  color: AppColors.error,
                ),
              ),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.error,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildMiniMapPreview(AppLocalizations l10n) {
    // Use unique key to force rebuild when location changes
    final mapKey = ValueKey('map_${_selectedLocation!.latitude}_${_selectedLocation!.longitude}');
    
    return Container(
      key: mapKey,
      height: 180,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary.withValues(alpha:0.3)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          children: [
            GoogleMap(
              key: mapKey,
              initialCameraPosition: CameraPosition(
                target: _selectedLocation!,
                zoom: 15,
              ),
              markers: {
                Marker(
                  markerId: const MarkerId('selected'),
                  position: _selectedLocation!,
                ),
              },
              zoomControlsEnabled: false,
              mapToolbarEnabled: false,
              myLocationButtonEnabled: false,
              scrollGesturesEnabled: false,
              zoomGesturesEnabled: false,
              rotateGesturesEnabled: false,
              tiltGesturesEnabled: false,
              liteModeEnabled: true,
            ),
            // Overlay to make it tappable
            Positioned.fill(
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => _openMapPicker(),
                  child: Container(),
                ),
              ),
            ),
            // Coordinates badge
            Positioned(
              bottom: 8,
              left: 8,
              right: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha:0.95),
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha:0.1),
                      blurRadius: 4,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.location_on,
                      color: AppColors.primary,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${_selectedLocation!.latitude.toStringAsFixed(5)}, ${_selectedLocation!.longitude.toStringAsFixed(5)}',
                        style: getRegularStyle(
                          fontSize: FontSize.size12,
                          fontFamily: FontConstant.cairo,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.edit_location_alt,
                      color: AppColors.primary.withValues(alpha:0.7),
                      size: 18,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openMapPicker() {
    MapLocationPicker.show(
      context,
      initialLocation: _selectedLocation,
      onLocationSelected: (location, iframe) {
        setState(() {
          _selectedLocation = location;
          _locationIframeController.text = iframe;
        });
        _updateDetails();
      },
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required String fieldKey,
    int maxLines = 1,
    bool isOptional = false,
    bool? isArabic,
    required void Function(String) onChanged,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final appLocale = Localizations.localeOf(context).languageCode;
    final isAppArabic = appLocale == 'ar';
    
    // Check if field has text to determine alignment
    final hasText = controller.text.isNotEmpty;
    
    // Get validation error for this field
    final errorText = _validationErrors[fieldKey];
    final hasError = errorText != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: getMediumStyle(
                fontSize: FontSize.size14,
                fontFamily: FontConstant.cairo,
                color: AppColors.textPrimary,
              ),
            ),
            if (isOptional)
              Text(
                ' (${l10n.optional})',
                style: getRegularStyle(
                  fontSize: FontSize.size12,
                  fontFamily: FontConstant.cairo,
                  color: AppColors.textSecondary,
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          onChanged: (value) {
            // Validate language if isArabic is specified
            if (isArabic != null) {
              setState(() {
                if (isArabic) {
                  _validationErrors[fieldKey] = _validateArabicField(value, fieldKey);
                } else {
                  _validationErrors[fieldKey] = _validateEnglishField(value, fieldKey);
                }
              });
            }
            onChanged(value);
          },
          // Text direction based on field type (Arabic/English) or app language if not specified
          textDirection: isArabic != null 
              ? (isArabic ? TextDirection.rtl : TextDirection.ltr)
              : (isAppArabic ? TextDirection.rtl : TextDirection.ltr),
          // Align based on: if empty follow app language, if has text follow field type
          textAlign: hasText 
              ? (isArabic != null 
                  ? (isArabic ? TextAlign.right : TextAlign.left)
                  : (isAppArabic ? TextAlign.right : TextAlign.left))
              : (isAppArabic ? TextAlign.right : TextAlign.left),
          decoration: InputDecoration(
            hintText: hint,
            hintTextDirection: isAppArabic ? TextDirection.rtl : TextDirection.ltr,
            hintStyle: getRegularStyle(
              fontSize: FontSize.size14,
              fontFamily: FontConstant.cairo,
              color: AppColors.textSecondary,
            ),
            errorText: errorText,
            errorStyle: getRegularStyle(
              fontSize: FontSize.size12,
              fontFamily: FontConstant.cairo,
              color: AppColors.error,
            ),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.all(16),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.borderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: hasError ? AppColors.error : AppColors.borderColor,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: hasError ? AppColors.error : AppColors.primary, 
                width: 2,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.error),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.error, width: 2),
            ),
          ),
        ),
      ],
    );
  }
}
