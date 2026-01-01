import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:amtalek_new/core/utils/theme/app_colors.dart';
import 'package:amtalek_new/core/utils/constant/styles_manger.dart';
import 'package:amtalek_new/core/utils/constant/font_manger.dart';
import 'package:amtalek_new/generated/app_localizations.dart';
import '../../data/models/search_filter_models.dart';

/// Compact trending searches displayed as horizontal chips
/// Designed to be minimal and not take much space
class TrendingSearchesSection extends StatelessWidget {
  final List<SearchTag> tags;
  final Function(SearchTag tag)? onTagTap;
  final bool hasMore;
  final bool isLoadingMore;
  final VoidCallback? onLoadMore;

  const TrendingSearchesSection({
    super.key,
    required this.tags,
    this.onTagTap,
    this.hasMore = false,
    this.isLoadingMore = false,
    this.onLoadMore,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    if (tags.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Compact header with fire icon
          Row(
            children: [
              const FaIcon(
                FontAwesomeIcons.fire,
                size: 12,
                color: AppColors.brightOrange,
              ),
              const SizedBox(width: 6),
              Text(
                l10n.trending_now,
                style: getMediumStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size14,
                  color: AppColors.textLight70,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Horizontal scrollable chips with pagination
          SizedBox(
            height: 36,
            child: NotificationListener<ScrollNotification>(
              onNotification: (notification) {
                if (notification is ScrollEndNotification) {
                  final metrics = notification.metrics;
                  if (metrics.pixels >= metrics.maxScrollExtent - 50) {
                    if (hasMore && !isLoadingMore && onLoadMore != null) {
                      onLoadMore!();
                    }
                  }
                }
                return false;
              },
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: tags.length + (hasMore ? 1 : 0),
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  // Loading indicator at the end
                  if (index >= tags.length) {
                    return _buildLoadingIndicator();
                  }
                  final tag = tags[index];
                  return _TrendingChip(
                    tag: tag,
                    onTap: () => onTagTap?.call(tag),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return Container(
      width: 40,
      alignment: Alignment.center,
      child: isLoadingMore
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: AppColors.primary,
              ),
            )
          : const SizedBox.shrink(),
    );
  }
}

class _TrendingChip extends StatelessWidget {
  final SearchTag tag;
  final VoidCallback? onTap;

  const _TrendingChip({
    required this.tag,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: AppColors.primary.withValues(alpha: 0.2),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Trending indicator with repeating number
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.brightOrange.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const FaIcon(
                      FontAwesomeIcons.arrowTrendUp,
                      size: 10,
                      color: AppColors.brightOrange,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${tag.repeatingNumber}',
                      style: getBoldStyle(
                        fontFamily: FontConstant.cairo,
                        fontSize: FontSize.size10,
                        color: AppColors.brightOrange,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                tag.tagText,
                style: getMediumStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size12,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
