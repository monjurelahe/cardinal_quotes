import 'package:cardinal_quotes/features/home/controllers/home-controller.dart';
import 'package:cardinal_quotes/features/home/widgets/announcement_section.dart';
import 'package:cardinal_quotes/features/home/widgets/custom_bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../widgets/category_grid.dart';
import '../widgets/featured_section.dart';
import '../widgets/top_navigation.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFC13B20), // Main orange/red background
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Top Navigation with Popular, Latest, etc.
              const TopNavigation(),
              
              // Category Grid
              const CategoryGrid(),
              
              // Featured Wallpaper Section
              FeaturedSection(
                title: "Featured Wallpaper",
                items: controller.featuredWallpapers,
                onSeeAll: () => controller.navigateToSeeAll('wallpapers'),
              ),
              
              // Featured Quotes Section
              FeaturedSection(
                title: "Featured Quotes",
                items: controller.featuredQuotes,
                onSeeAll: () => controller.navigateToSeeAll('quotes'),
              ),
              
              // Featured Memorial Cards Section
              FeaturedSection(
                title: "Featured Memorial Cards",
                items: controller.featuredMemorialCards,
                onSeeAll: () => controller.navigateToSeeAll('memorial-cards'),
              ),
              
              // Announcement Section
              const AnnouncementSection(),
              
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(),
    );
  }
}
