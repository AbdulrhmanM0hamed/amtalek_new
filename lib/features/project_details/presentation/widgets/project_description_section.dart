import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart' as html;
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../generated/app_localizations.dart';

class ProjectDescriptionSection extends StatefulWidget {
  final String description;

  const ProjectDescriptionSection({
    super.key,
    required this.description,
  });

  @override
  State<ProjectDescriptionSection> createState() =>
      _ProjectDescriptionSectionState();
}

class _ProjectDescriptionSectionState extends State<ProjectDescriptionSection> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primary.withValues(alpha:0.15),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.primary,
                      AppColors.primary.withValues(alpha:0.7),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.description,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                loc.description,
                style: getBoldStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size18,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Description HTML Content
          AnimatedCrossFade(
            firstChild: ClipRect(
              child: SizedBox(
                height: 100,
                child: html.Html(
                  data: widget.description,
                  style: {
                    "body": html.Style(
                      fontFamily: FontConstant.cairo,
                      fontSize: html.FontSize(14),
                      color: AppColors.textSecondary,
                      margin: html.Margins.zero,
                      padding: html.HtmlPaddings.zero,
                      textAlign: TextAlign.justify,
                    ),
                    "p": html.Style(
                      fontFamily: FontConstant.cairo,
                      fontSize: html.FontSize(14),
                      color: AppColors.textSecondary,
                      margin: html.Margins.only(bottom: 8),
                    ),
                    "strong": html.Style(
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                    "h2": html.Style(
                      fontFamily: FontConstant.cairo,
                      fontSize: html.FontSize(16),
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                      margin: html.Margins.only(bottom: 8),
                    ),
                    "div": html.Style(
                      margin: html.Margins.zero,
                      padding: html.HtmlPaddings.zero,
                    ),
                  },
                ),
              ),
            ),
            secondChild: html.Html(
              data: widget.description,
              style: {
                "body": html.Style(
                  fontFamily: FontConstant.cairo,
                  fontSize: html.FontSize(14),
                  color: AppColors.textSecondary,
                  margin: html.Margins.zero,
                  padding: html.HtmlPaddings.zero,
                  textAlign: TextAlign.justify,
                ),
                "p": html.Style(
                  fontFamily: FontConstant.cairo,
                  fontSize: html.FontSize(14),
                  color: AppColors.textSecondary,
                  margin: html.Margins.only(bottom: 8),
                ),
                "strong": html.Style(
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
                "h2": html.Style(
                  fontFamily: FontConstant.cairo,
                  fontSize: html.FontSize(16),
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                  margin: html.Margins.only(bottom: 8),
                ),
                "div": html.Style(
                  margin: html.Margins.zero,
                  padding: html.HtmlPaddings.zero,
                ),
              },
            ),
            crossFadeState: _isExpanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 300),
          ),

          const SizedBox(height: 16),

          // Read More Button
          InkWell(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.primary.withValues(alpha:0.1),
                    AppColors.primary.withValues(alpha:0.05),
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.primary.withValues(alpha:0.3),
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _isExpanded ? loc.read_less : loc.read_more,
                    style: getBoldStyle(
                      fontFamily: FontConstant.cairo,
                      fontSize: FontSize.size14,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    _isExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: AppColors.primary,
                    size: 20,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
