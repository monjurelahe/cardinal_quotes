import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FeaturedSection extends StatefulWidget {
  final String title;
  final RxList<Map<String, String>> items;
  final VoidCallback onSeeAll;

  const FeaturedSection({
    super.key,
    required this.title,
    required this.items,
    required this.onSeeAll,
  });

  @override
  State<FeaturedSection> createState() => _FeaturedSectionState();
}

class _FeaturedSectionState extends State<FeaturedSection>
    with TickerProviderStateMixin {
  late PageController _pageController;
  late AnimationController _animationController;
  final RxInt _currentPage = 0.obs;
  final RxBool _isExpanded = false.obs;
  final int _itemsPerPage = 4;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  int get _totalPages => (widget.items.length / _itemsPerPage).ceil();

  void _toggleExpanded() {
    _isExpanded.value = !_isExpanded.value;
    if (_isExpanded.value) {
      _animationController.forward();
    } else {
      _animationController.reverse();
    }
  }

  Widget _buildItemCard(Map<String, String> item, {double? width}) {
    return Container(
      width: width ?? 100,
      margin: const EdgeInsets.only(right: 12, bottom: 12),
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
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Container(
          color: Colors.grey[300],
          child: Center(
            child: Text(
              item['title'] ?? '',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: Colors.black54,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHorizontalView() {
    return Column(
      children: [
        // Horizontal PageView
        SizedBox(
          height: 120,
          child: Obx(
            () => PageView.builder(
              controller: _pageController,
              onPageChanged: (index) => _currentPage.value = index,
              itemCount: _totalPages,
              itemBuilder: (context, pageIndex) {
                final startIndex = pageIndex * _itemsPerPage;
                final endIndex = (startIndex + _itemsPerPage).clamp(
                  0,
                  widget.items.length,
                );
                final pageItems = widget.items.sublist(startIndex, endIndex);

                return ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: pageItems.length,
                  itemBuilder: (context, index) {
                    return _buildItemCard(pageItems[index]);
                  },
                );
              },
            ),
          ),
        ),

        // Page Indicators
        if (_totalPages > 1) ...[
          const SizedBox(height: 12),
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_totalPages, (index) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: _currentPage.value == index ? 20 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _currentPage.value == index
                        ? Colors.white
                        : Colors.white.withOpacity(0.4),
                    borderRadius: BorderRadius.circular(4),
                  ),
                );
              }),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildExpandedGrid() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Obx(
        () => GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.85,
          ),
          itemCount: widget.items.length,
          itemBuilder: (context, index) {
            return _buildItemCard(widget.items[index], width: double.infinity);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 24),
      child: Column(
        children: [
          // Section Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    _toggleExpanded();
                    widget.onSeeAll();
                  },
                  child: Row(
                    children: [
                      Obx(
                        () => Text(
                          _isExpanded.value ? "Show Less" : "See All",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Obx(
                        () => AnimatedRotation(
                          turns: _isExpanded.value ? 0.25 : 0,
                          duration: const Duration(milliseconds: 200),
                          child: const Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.white,
                            size: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Content View
          Obx(
            () => AnimatedCrossFade(
              firstChild: _buildHorizontalView(),
              secondChild: _buildExpandedGrid(),
              crossFadeState: _isExpanded.value
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 300),
            ),
          ),
        ],
      ),
    );
  }
}
