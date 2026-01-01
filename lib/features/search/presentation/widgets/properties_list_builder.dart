import 'package:flutter/material.dart';
import '../../../../core/models/property_card_model.dart';
import '../../../home/data/models/property_model.dart';
import '../../../home/presentation/widgets/property_card_new.dart';
import '../../../home/presentation/widgets/banner_carousel.dart';
import '../../../home/data/dummy_data.dart';
import '../../data/models/search_filter_models.dart';
import 'trending_searches_section.dart';
import 'price_insights_section.dart';

class PropertiesListBuilder extends StatelessWidget {
  final List<PropertyModel> properties;
  final List<SearchTag> searchTags;
  final Function(SearchTag tag)? onTagTap;

  const PropertiesListBuilder({
    super.key,
    required this.properties,
    this.searchTags = const [],
    this.onTagTap,
  });

  @override
  Widget build(BuildContext context) {
    // Create a list of widgets that includes properties and sections
    List<Widget> items = [];
    
    for (int i = 0; i < properties.length; i++) {
      // Add property card
      items.add(_buildPropertyCard(i));
      
      // Add trending section after 2nd property (index 1)
      if (i == 1 && searchTags.isNotEmpty) {
        items.add(const SizedBox(height: 16));
        items.add(TrendingSearchesSection(
          tags: searchTags,
          onTagTap: onTagTap,
        ));
        items.add(const SizedBox(height: 16));
      }
      
      // Add price insights after 4th property (index 3) - accounting for trending section
      if (i == 3) {
        items.add(const SizedBox(height: 16));
        items.add(const PriceInsightsSection());
        items.add(const SizedBox(height: 16));
      }
      
      // Add banner carousel every 6 properties (after 6th, 12th, 18th property, etc.)
      if ((i + 1) % 6 == 0 && i >= 5) {
        items.add(const SizedBox(height: 20));
        items.add(_buildBannerSection());
        items.add(const SizedBox(height: 20));
      }
      
      // Add extra spacing for the last property
      if (i == properties.length - 1) {
        items.add(const SizedBox(height: 120)); // Space for floating button
      }
    }
    
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) => items[index],
        childCount: items.length,
      ),
    );
  }

  Widget _buildPropertyCard(int index) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: PropertyCardNew(
        property: PropertyCardModel.fromPropertyModel(properties[index]),
      ),
    );
  }

  Widget _buildBannerSection() {
    return BannerCarousel(bannerImages: DummyData.getBannerImages());
  }
}
