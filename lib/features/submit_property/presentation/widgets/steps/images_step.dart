import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import '../../../../../core/utils/theme/app_colors.dart';
import '../../../../../core/utils/constant/styles_manger.dart';
import '../../../../../core/utils/constant/font_manger.dart';
import '../../../../../generated/app_localizations.dart';
import '../../../data/models/submit_property_form_data.dart';
import '../../cubit/submit_property_cubit.dart';

class ImagesStep extends StatelessWidget {
  final SubmitPropertyFormData formData;

  const ImagesStep({super.key, required this.formData});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final cubit = context.read<SubmitPropertyCubit>();
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.property_images,
            style: getBoldStyle(
              fontSize: FontSize.size18,
              fontFamily: FontConstant.cairo,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.property_images_desc,
            style: getRegularStyle(
              fontSize: FontSize.size14,
              fontFamily: FontConstant.cairo,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 24),
          
          // Primary Image
          Text(
            l10n.primary_image,
            style: getMediumStyle(
              fontSize: FontSize.size16,
              fontFamily: FontConstant.cairo,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          _PrimaryImagePicker(
            image: formData.primaryImage,
            onPick: () => _pickImage(context, cubit, isPrimary: true),
          ),
          
          const SizedBox(height: 32),
          
          // Slider Images
          Row(
            children: [
              Text(
                l10n.slider_images,
                style: getMediumStyle(
                  fontSize: FontSize.size16,
                  fontFamily: FontConstant.cairo,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                ' (${l10n.optional})',
                style: getRegularStyle(
                  fontSize: FontSize.size14,
                  fontFamily: FontConstant.cairo,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _SliderImagesPicker(
            images: formData.sliderImages,
            onAdd: () => _pickImage(context, cubit, isPrimary: false),
            onRemove: (index) => cubit.removeSliderImage(index),
          ),
        ],
      ),
    );
  }

  Future<void> _pickImage(BuildContext context, SubmitPropertyCubit cubit, {required bool isPrimary}) async {
    final picker = ImagePicker();
    final source = await _showImageSourceDialog(context);
    
    if (source == null) return;
    
    final pickedFile = await picker.pickImage(
      source: source,
      maxWidth: 1920,
      maxHeight: 1080,
      imageQuality: 85,
    );
    
    if (pickedFile != null) {
      // Copy file to app documents directory to prevent cache deletion
      final appDir = await getApplicationDocumentsDirectory();
      final fileName = 'property_${DateTime.now().millisecondsSinceEpoch}_${pickedFile.path.split('/').last}';
      final savedFile = File('${appDir.path}/$fileName');
      
      // Read bytes and write to new location
      final bytes = await File(pickedFile.path).readAsBytes();
      await savedFile.writeAsBytes(bytes);
      
      if (isPrimary) {
        cubit.setPrimaryImage(savedFile);
      } else {
        cubit.addSliderImage(savedFile);
      }
    }
  }

  Future<ImageSource?> _showImageSourceDialog(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    
    return showModalBottomSheet<ImageSource>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l10n.select_image_source,
                style: getBoldStyle(
                  fontSize: FontSize.size16,
                  fontFamily: FontConstant.cairo,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 16),
              ListTile(
                leading: const Icon(Icons.camera_alt, color: AppColors.primary),
                title: Text(l10n.camera),
                onTap: () => Navigator.pop(context, ImageSource.camera),
              ),
              ListTile(
                leading: const Icon(Icons.photo_library, color: AppColors.primary),
                title: Text(l10n.gallery),
                onTap: () => Navigator.pop(context, ImageSource.gallery),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PrimaryImagePicker extends StatelessWidget {
  final File? image;
  final VoidCallback onPick;

  const _PrimaryImagePicker({
    this.image,
    required this.onPick,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    return GestureDetector(
      onTap: onPick,
      child: Container(
        height: 200,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: image != null ? AppColors.primary : AppColors.borderColor,
            width: image != null ? 2 : 1,
            style: image != null ? BorderStyle.solid : BorderStyle.none,
          ),
        ),
        child: image != null
            ? Stack(
                fit: StackFit.expand,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(11),
                    child: Image.file(image!, fit: BoxFit.cover),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(Icons.edit, color: Colors.white, size: 20),
                    ),
                  ),
                ],
              )
            : DashedBorder(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.add_photo_alternate_outlined, size: 48, color: AppColors.textSecondary),
                    const SizedBox(height: 8),
                    Text(
                      l10n.tap_to_add_image,
                      style: getRegularStyle(
                        fontSize: FontSize.size14,
                        fontFamily: FontConstant.cairo,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}

class _SliderImagesPicker extends StatelessWidget {
  final List<File> images;
  final VoidCallback onAdd;
  final void Function(int) onRemove;

  const _SliderImagesPicker({
    required this.images,
    required this.onAdd,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    return SizedBox(
      height: 120,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          // Add button
          GestureDetector(
            onTap: onAdd,
            child: Container(
              width: 100,
              margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.borderColor),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.add, size: 32, color: AppColors.primary),
                  const SizedBox(height: 4),
                  Text(
                    l10n.add,
                    style: getMediumStyle(
                      fontSize: FontSize.size12,
                      fontFamily: FontConstant.cairo,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Images
          ...images.asMap().entries.map((entry) {
            final index = entry.key;
            final image = entry.value;
            
            return Container(
              width: 100,
              margin: const EdgeInsets.only(right: 12),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.file(image, fit: BoxFit.cover),
                  ),
                  Positioned(
                    top: 4,
                    right: 4,
                    child: GestureDetector(
                      onTap: () => onRemove(index),
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: AppColors.error,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.close, color: Colors.white, size: 16),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

class DashedBorder extends StatelessWidget {
  final Widget child;

  const DashedBorder({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _DashedBorderPainter(),
      child: child,
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.borderColor
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    const dashWidth = 8.0;
    const dashSpace = 4.0;
    final path = Path()
      ..addRRect(RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        const Radius.circular(12),
      ));

    final pathMetrics = path.computeMetrics();
    for (final metric in pathMetrics) {
      double distance = 0;
      while (distance < metric.length) {
        final start = distance;
        final end = (distance + dashWidth).clamp(0, metric.length);
        canvas.drawPath(metric.extractPath(start, end.toDouble()), paint);
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
