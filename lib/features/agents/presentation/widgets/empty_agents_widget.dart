import 'package:amtalek_new/core/utils/constant/font_manger.dart';
import 'package:flutter/material.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../generated/app_localizations.dart';

class EmptyAgentsWidget extends StatelessWidget {
  final String? searchKeyword;
  final VoidCallback? onClearSearch;

  const EmptyAgentsWidget({
    super.key,
    this.searchKeyword,
    this.onClearSearch,
  });

  @override
  Widget build(BuildContext context) {
    final isSearching = searchKeyword != null && searchKeyword!.isNotEmpty;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon/Illustration
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha:0.1),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Icon(
                  isSearching ? Icons.search_off_rounded : Icons.business_outlined,
                  size: 100,
                  color: AppColors.primary.withValues(alpha:0.5),
                ),
              ),
            ),
            
            const SizedBox(height: 32),
            
            // Title
            Text(
              isSearching ? AppLocalizations.of(context)!.no_results : AppLocalizations.of(context)!.no_companies,
              style: const TextStyle(
                fontFamily: FontConstant.cairo,
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 12),
            
            // Description
            Text(
              isSearching
                  ? 'لم نتمكن من العثور على نتائج لـ "$searchKeyword"\nجرب البحث بكلمات مختلفة'
                  : AppLocalizations.of(context)!.no_companies_available,
              style: TextStyle(
                fontFamily: FontConstant.cairo,
                fontSize: 16,
                fontWeight: FontWeight.normal,
                color: Colors.grey[600]!,
              ),
              textAlign: TextAlign.center,
            ),
            
            if (isSearching && onClearSearch != null) ...[
              const SizedBox(height: 32),
              
              // Clear Search Button
            //   ElevatedButton.icon(
            //     onPressed: onClearSearch,
            //     icon: const Icon(Icons.clear_rounded),
            //     label: const Text(
            //       'مسح البحث',
            //       style: TextStyle(
            //         fontFamily: FontConstant.cairo,
            //         fontSize: 16,
            //         fontWeight: FontWeight.bold,
            //         color: Colors.white,
            //       ),
            //     ),
            //     style: ElevatedButton.styleFrom(
            //       backgroundColor: AppColors.primary,
            //       foregroundColor: Colors.white,
            //       padding: const EdgeInsets.symmetric(
            //         horizontal: 32,
            //         vertical: 16,
            //       ),
            //       shape: RoundedRectangleBorder(
            //         borderRadius: BorderRadius.circular(12),
            //       ),
            //       elevation: 2,
            //     ),
            //   ),
             ],
          ],
        ),
      ),
    );
  }
}
