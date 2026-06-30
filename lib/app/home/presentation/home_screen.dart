import 'package:flutter/material.dart';
import 'package:machinetest_jaseela/core/extensions/margin_extn.dart';
import 'package:machinetest_jaseela/core/theme/colors.dart';
import 'package:machinetest_jaseela/core/widgets/app_text.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.email});
  final String? email;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const _categories = ['All', 'Combos', 'Sliders', 'Classic'];
  int _selectedCategory = 0;
  int _selectedTab = 0;

  static const _foods = <_Food>[
    _Food('Hamburger', 'Chicken Burger', '4.6'),
    _Food('Cheeseburger', "Wendy's Burger", '4.9'),
    _Food('Hamburger', 'Fried Chicken Burger', '4.5'),
    _Food('Hamburger', 'Veggie Burger', '4.8'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header(),
              22.hBox,
              _searchBar(),
              20.hBox,
              _categoryChips(),
              18.hBox,
              Expanded(child: _foodGrid()),
            ],
          ),
        ),
      ),
      floatingActionButton: _AddButton(onTap: () {}),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: _BottomBar(
        currentIndex: _selectedTab,
        onTap: (i) => setState(() => _selectedTab = i),
      ),
    );
  }

  Widget _header() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset('assets/images/Foodgo.png', height: 34),
              8.hBox,
              AppText(
                'Order your favourite food!',
                size: 13,
                color: AppColors.grey,
              ),
            ],
          ),
        ),
        const CircleAvatar(
          radius: 24,
          backgroundColor: Color(0xFFEFEFEF),
          child: Icon(Icons.person, color: AppColors.grey),
        ),
      ],
    );
  }

  Widget _searchBar() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 54,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.fieldBorder),
            ),
            child: Row(
              children: [
                const Icon(Icons.search, color: AppColors.grey),
                8.wBox,
                const Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      isCollapsed: true,
                      hintText: 'Search',
                      hintStyle: TextStyle(color: AppColors.hintGrey),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        12.wBox,
        Container(
          height: 54,
          width: 54,
          decoration: BoxDecoration(
            color: AppColors.brandYellow,
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(Icons.tune, color: AppColors.white),
        ),
      ],
    );
  }

  Widget _categoryChips() {
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        separatorBuilder: (_, _) => 10.wBox,
        itemBuilder: (context, index) {
          final selected = index == _selectedCategory;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = index),
            child: Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 22),
              decoration: BoxDecoration(
                color: selected
                    ? AppColors.brandYellow
                    : const Color(0xFFF3F3F3),
                borderRadius: BorderRadius.circular(20),
              ),
              child: AppText(
                _categories[index],
                size: 14,
                weight: FontWeight.w600,
                color: selected ? AppColors.white : AppColors.darkGrey,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _foodGrid() {
    return GridView.builder(
      padding: const EdgeInsets.only(bottom: 16),
      itemCount: _foods.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.78,
      ),
      itemBuilder: (context, index) => _FoodCard(food: _foods[index]),
    );
  }
}

class _AddButton extends StatelessWidget {
  const _AddButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: onTap,
      backgroundColor: AppColors.brandYellow,
      elevation: 3,
      shape: const CircleBorder(
        side: BorderSide(color: AppColors.white, width: 4),
      ),
      child: const Icon(Icons.add, color: AppColors.white, size: 30),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({required this.currentIndex, required this.onTap});

  final int currentIndex;
  final ValueChanged<int> onTap;

  static const _icons = [
    Icons.home_filled,
    Icons.restaurant_menu,
    Icons.receipt_long_outlined,
    Icons.favorite_border,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.brandYellow,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(0),
              _navItem(1),
              const SizedBox(width: 48),
              _navItem(2),
              _navItem(3),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(int index) {
    final selected = index == currentIndex;
    return IconButton(
      onPressed: () => onTap(index),
      icon: Icon(
        _icons[index],
        color: selected
            ? AppColors.white
            : AppColors.white.withValues(alpha: 0.6),
        size: 26,
      ),
    );
  }
}

class _FoodCard extends StatelessWidget {
  const _FoodCard({required this.food});

  final _Food food;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.star, color: Color(0xFFF5A623), size: 16),
                  4.wBox,
                  AppText(
                    food.rating,
                    size: 13,
                    weight: FontWeight.w700,
                    color: AppColors.black,
                  ),
                ],
              ),
              const Icon(
                Icons.favorite_border,
                color: AppColors.grey,
                size: 18,
              ),
            ],
          ),
          Expanded(
            child: Center(
              child: Image.asset(
                'assets/images/image 4.png',
                fit: BoxFit.contain,
              ),
            ),
          ),
          AppText(
            food.title,
            size: 15,
            weight: FontWeight.w700,
            color: AppColors.black,
          ),
          2.hBox,
          AppText(food.subtitle, size: 12, color: AppColors.grey),
        ],
      ),
    );
  }
}

class _Food {
  final String title;
  final String subtitle;
  final String rating;

  const _Food(this.title, this.subtitle, this.rating);
}
