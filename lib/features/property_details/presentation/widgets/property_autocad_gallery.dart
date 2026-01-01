// import 'package:flutter/material.dart';
// import 'package:photo_view/photo_view.dart';
// import 'package:photo_view/photo_view_gallery.dart';
// import '../../../../core/utils/constant/font_manger.dart';
// import '../../../../core/utils/constant/styles_manger.dart';
// import '../../../../core/utils/theme/app_colors.dart';
// import '../../../../generated/app_localizations.dart';
// import '../../data/models/property_details_model.dart';

// class PropertyAutocadGallery extends StatefulWidget {
//   final List<PropertyAutocad> autocads;

//   const PropertyAutocadGallery({
//     super.key,
//     required this.autocads,
//   });

//   /// Navigate to the AutoCAD gallery screen
//   static void show(BuildContext context, List<PropertyAutocad> autocads) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => PropertyAutocadGallery(autocads: autocads),
//       ),
//     );
//   }

//   @override
//   State<PropertyAutocadGallery> createState() => _PropertyAutocadGalleryState();
// }

// class _PropertyAutocadGalleryState extends State<PropertyAutocadGallery> {
//   late PageController _pageController;
//   int _currentIndex = 0;

//   @override
//   void initState() {
//     super.initState();
//     _pageController = PageController();
//   }

//   @override
//   void dispose() {
//     _pageController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final l10n = AppLocalizations.of(context);

//     return Scaffold(
//       backgroundColor: Colors.black,
//       appBar: AppBar(
//         backgroundColor: Colors.black,
//         leading: IconButton(
//           onPressed: () => Navigator.pop(context),
//           icon: const Icon(Icons.close, color: Colors.white),
//         ),
//         title: Text(
//           l10n?.autocad ?? 'الأوتوكاد',
//           style: getBoldStyle(
//             fontFamily: FontConstant.cairo,
//             fontSize: FontSize.size18,
//             color: Colors.white,
//           ),
//         ),
//         centerTitle: true,
//         actions: [
//           // Page indicator
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//             margin: const EdgeInsets.only(right: 16),
//             decoration: BoxDecoration(
//               color: Colors.white.withValues(alpha: 0.2),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Text(
//               '${_currentIndex + 1} / ${widget.autocads.length}',
//               style: getMediumStyle(
//                 fontFamily: FontConstant.cairo,
//                 fontSize: FontSize.size14,
//                 color: Colors.white,
//               ),
//             ),
//           ),
//         ],
//       ),
//       body: PhotoViewGallery.builder(
//         itemCount: widget.autocads.length,
//         pageController: _pageController,
//         onPageChanged: (index) {
//           setState(() {
//             _currentIndex = index;
//           });
//         },
//         builder: (context, index) {
//           return PhotoViewGalleryPageOptions(
//             imageProvider: NetworkImage(widget.autocads[index].image),
//             minScale: PhotoViewComputedScale.contained,
//             maxScale: PhotoViewComputedScale.covered * 3,
//             heroAttributes: PhotoViewHeroAttributes(tag: 'autocad_$index'),
//           );
//         },
//         scrollPhysics: const BouncingScrollPhysics(),
//         backgroundDecoration: const BoxDecoration(color: Colors.black),
//         loadingBuilder: (context, event) => Center(
//           child: CircularProgressIndicator(
//             value: event == null
//                 ? null
//                 : event.cumulativeBytesLoaded / (event.expectedTotalBytes ?? 1),
//             color: AppColors.primary,
//           ),
//         ),
//       ),
//     );
//   }
// }
