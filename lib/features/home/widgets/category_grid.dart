import 'package:cardinal_quotes/core/theme/const/image_path.dart';
import 'package:cardinal_quotes/features/home/controllers/home-controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class CategoryGrid extends GetView<HomeController> {
  const CategoryGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {'icon': ImagePath.cardinal_sounds, 'title': 'Cardinal\nSounds', 'type': 'asset'},
      {'icon': ImagePath.wallpaper,  'title': 'Wallpaper', 'type': 'asset'},
      {'icon': ImagePath.nature_sounds, 'title': 'Nature\nSounds', 'type': 'asset'},
      {'icon': ImagePath.sleeping_sounds,  'title': 'Sleeping\nSounds', 'type': 'asset'},
      {'icon': ImagePath.meditation,  'title': 'Meditation', 'type': 'asset'},
      {'icon': ImagePath.breathing,  'title': 'Breathing\nExercises', 'type': 'asset'},
      {'icon': ImagePath.short_questions,  'title': 'Short\nMeditations', 'type': 'asset'},
      {'icon': ImagePath.meditational_audios,  'title': 'Meditational\nAudios', 'type': 'asset'},
      {'icon': ImagePath.top_quotes,  'title': 'Top\nQuotes', 'type': 'asset'},
      {'icon': ImagePath.checkin,  'title': 'Soul\nCheck-In', 'type': 'asset'},
      {'icon': ImagePath.sacred_journals,  'title': 'Sacred\nJournals', 'type': 'asset'},
      {'icon': ImagePath.medicine_notes,  'title': 'Medicine\nNotes', 'type': 'asset'},
      {'icon': ImagePath.memorial_cards,  'title': 'Memorial\nCards', 'type': 'asset'},
      {'icon': ImagePath.sad,  'title': 'Save', 'type': 'asset'},
      {'icon': ImagePath.cardinal_quotes,  'title': 'Cardinal\nQuotes', 'type': 'asset'},
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 11),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.1,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return GestureDetector(
            onTap: () => controller.navigateToCategory(category['title']!),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF5E6D3),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    category['type'] == 'asset'
        ? Image.asset(
            category['icon']!,
            width: 36,
            height: 36,
          )
        : Text(
            category['icon']!,
            style: const TextStyle(fontSize: 28),
          ),
    const SizedBox(height: 8),
    Text(
      category['title']!,
      textAlign: TextAlign.center,
      style: const TextStyle(
        color: Color(0xFF8B4513),
        fontSize: 12,
        fontWeight: FontWeight.w500,
        height: 1.2,
      ),
    ),
  ],
),

            ),
          );
        },
      ),
    );
  }
}
