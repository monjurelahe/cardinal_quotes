import 'package:get/get.dart';

class HomeController extends GetxController {
  var selectedTabIndex = 0.obs;
  var isLoading = false.obs;

  // Sample data for featured content
  final featuredWallpapers = <Map<String, String>>[
    {'image': 'assets/wallpapers/work_wallpaper.jpg', 'title': 'Work'},
    {'image': 'assets/wallpapers/workout_wallpaper.jpg', 'title': 'Workout'},
    {'image': 'assets/wallpapers/relax_wallpaper.jpg', 'title': 'Relax'},
    {'image': 'assets/wallpapers/nature_wallpaper.jpg', 'title': 'Nature'},
    {'image': 'assets/wallpapers/mountain_wallpaper.jpg', 'title': 'Mountain'},
    {'image': 'assets/wallpapers/ocean_wallpaper.jpg', 'title': 'Ocean'},
    {'image': 'assets/wallpapers/sunset_wallpaper.jpg', 'title': 'Sunset'},
    {'image': 'assets/wallpapers/space_wallpaper.jpg', 'title': 'Space'},
  ].obs;

  final featuredQuotes = <Map<String, String>>[
    {'image': 'assets/quotes/focus_quote.jpg', 'title': 'Focus Quote'},
    {'image': 'assets/quotes/rest_quote.jpg', 'title': 'Get More Rest'},
    {'image': 'assets/quotes/motivation_quote.jpg', 'title': 'Motivation'},
    {'image': 'assets/quotes/inspiration_quote.jpg', 'title': 'Inspiration'},
    {'image': 'assets/quotes/success_quote.jpg', 'title': 'Success'},
    {'image': 'assets/quotes/wisdom_quote.jpg', 'title': 'Wisdom'},
    {'image': 'assets/quotes/courage_quote.jpg', 'title': 'Courage'},
    {'image': 'assets/quotes/peace_quote.jpg', 'title': 'Peace'},
    {'image': 'assets/quotes/love_quote.jpg', 'title': 'Love'},
  ].obs;

  final featuredMemorialCards = <Map<String, String>>[
    {'image': 'assets/cards/dont_give_up.jpg', 'title': "Don't Give Up"},
    {
      'image': 'assets/cards/struggle_strong.jpg',
      'title': 'Struggle Makes You Strong',
    },
    {'image': 'assets/cards/be_someone.jpg', 'title': 'Be Someone'},
    {
      'image': 'assets/cards/believe_yourself.jpg',
      'title': 'Believe in Yourself',
    },
    {'image': 'assets/cards/keep_going.jpg', 'title': 'Keep Going'},
    {'image': 'assets/cards/stay_positive.jpg', 'title': 'Stay Positive'},
    {'image': 'assets/cards/dream_big.jpg', 'title': 'Dream Big'},
  ].obs;

  void onTabChanged(int index) {
    selectedTabIndex.value = index;
  }

  void navigateToCategory(String category) {
    // Navigation logic will be implemented when you provide more screens
    print('Navigating to: $category');
  }

  void navigateToSeeAll(String section) {
    // Navigation logic for "See All" buttons
    print('See all: $section');
  }
}
