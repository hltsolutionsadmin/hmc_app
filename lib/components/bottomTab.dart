import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:himanesh_medical_center/presentation/screens/catagories/test_catagories_screen.dart';
import '../core/constants/colors.dart';

class BottomTab extends StatefulWidget {
  final int? businessId;
  const BottomTab({super.key, this.businessId});

  @override
  _BottomTabState createState() => _BottomTabState();
}

class _BottomTabState extends State<BottomTab> {
  late PageController _pageController;
  int _currentPage = 0;

  late List<_TabItem> _allTabs; // <-- declare here

  List<_TabItem> get _enabledTabs =>
      _allTabs.where((tab) => tab.enabled).toList();

  @override
  void initState() {
    super.initState();
    _pageController = PageController();

    _allTabs = [
      _TabItem(
        page: TestCategoriesScreen(
            // businessId: widget.businessId ?? 0, // ✅ now allowed
            ),
        icon: Icons.home_rounded,
        label: 'Home',
        enabled: true,
      ),
      _TabItem(
        page: const Center(child: Text('Network Page is Under Development')),
        icon: Icons.people_alt_rounded,
        label: 'Network',
        enabled: false,
      ),
      // _TabItem(
      //   page: const InternshipListScreen(),
      //   icon: Icons.work_outline_rounded,
      //   label: 'Internships',
      //   enabled: true,
      // ),
      _TabItem(
        page: const Center(
            child: Text('Notifications Page is Under Development')),
        icon: Icons.notifications_active_rounded,
        label: 'Alerts',
        enabled: false,
      ),
      // _TabItem(
      //   page: const ProfileScreen(),
      //   icon: Icons.person_rounded,
      //   label: 'Profile',
      //   enabled: true,
      // ),
    ];
    
  }

  void _onItemTapped(int index) {
    _pageController.jumpToPage(index);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    final visibleTabs = _enabledTabs;

    return Scaffold(
      extendBody: true,
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        onPageChanged: (index) {
          setState(() => _currentPage = index);
        },
        children: visibleTabs.map((e) => e.page).toList(),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 16.0, left: 16, right: 16),
        child: Container(
          height: 70,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: const Color.fromARGB(255, 194, 218, 230).withOpacity(0.8),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(visibleTabs.length, (index) {
                  final isSelected = _currentPage == index;
                  final tab = visibleTabs[index];

                  return GestureDetector(
                    onTap: () => _onItemTapped(index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      decoration: isSelected
                          ? BoxDecoration(
                              color: AppColor.PrimaryColor.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(20),
                            )
                          : null,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            tab.icon,
                            size: isSelected ? 28 : 24,
                            color: isSelected
                                ? AppColor.PrimaryColor
                                : Colors.grey.shade600,
                          ),
                          if (isSelected)
                            Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Text(
                                tab.label,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: AppColor.PrimaryColor,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TabItem {
  final Widget page;
  final IconData icon;
  final String label;
  final bool enabled;

  _TabItem({
    required this.page,
    required this.icon,
    required this.label,
    required this.enabled,
  });
}
