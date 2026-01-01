import 'package:flutter/material.dart';
import '../../data/dummy_data.dart';
import '../widgets/home_app_bar.dart';
import '../widgets/home_drawer.dart';
import '../widgets/banner_carousel.dart';
import '../widgets/category_selector.dart';
import '../sections/quick_actions_grid_section.dart';
import '../sections/featured_properties_section.dart';
import '../sections/projects_carousel_section.dart';
import '../sections/projects_grid_section.dart';
import '../sections/cities_section.dart';
import '../sections/rent_properties_section.dart';
import '../sections/villas_grid_section.dart';
import '../sections/all_properties_section.dart';
import '../sections/commercial_shops_section.dart';
import '../sections/news_section.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final properties = DummyData.getProperties();
    final projects = DummyData.getProjects();
    final cities = DummyData.getCities();
    final news = DummyData.getNews();
    final categories = DummyData.getCategories();
    final banners = DummyData.getBannerImages();

    final featuredProperties = properties.where((p) => p.isFeatured).toList();
    final rentProperties = properties
        .where((p) => p.listingType == 'إيجار')
        .toList();
    final villas = properties.where((p) => p.propertyType == 'فيلا').toList();

    return Scaffold(
      appBar: const HomeAppBar(),
      drawer: const HomeDrawer(),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              // Banner Carousel
              BannerCarousel(bannerImages: banners),
              const SizedBox(height: 8),
              // Category Selector
              CategorySelector(categories: categories),
              const SizedBox(height: 0),
              const QuickActionsGridSection(),
              const SizedBox(height: 8),
              // Featured Properties Section
              FeaturedPropertiesSection(featuredProperties: featuredProperties),
              const SizedBox(height: 8),
              // Projects Carousel Section
              ProjectsCarouselSection(projects: projects),
              const SizedBox(height: 8),
              // Projects Grid Section
              LatestPropertiesSection(properties: properties),
              const SizedBox(height: 8),
              // Cities Section
              CitiesSection(cities: cities),
              const SizedBox(height: 8),
              // Rent Properties Section
              RentPropertiesSection(rentProperties: rentProperties),
              const SizedBox(height: 8),
              // Banner Carousel (Middle)
              BannerCarousel(bannerImages: banners),
              const SizedBox(height: 8),
              // Villas Grid Section
              VillasGridSection(villas: villas),
              const SizedBox(height: 8),
              // All Properties Section
              AllPropertiesSection(properties: properties),
              const SizedBox(height: 8),
              // Commercial Shops Section
              CommercialShopsSection(properties: properties),
              // News Section
              NewsSection(news: news),
              const SizedBox(height: 24),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
