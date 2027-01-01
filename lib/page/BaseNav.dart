import 'package:fit_help_app/page/PageAkunSaya.dart';
import 'package:fit_help_app/page/PageListChat.dart';
import 'package:fit_help_app/page/nav/PageBeranda.dart';
import 'package:fit_help_app/theme/app_theme.dart';
import 'package:flutter/material.dart';

class BaseNav extends StatefulWidget {
  static const String routeName = '/BaseNav';

  final int initialIndex;
  final bool openIdentifikasiSheet;

  const BaseNav({
    super.key,
    this.initialIndex = 0,
    this.openIdentifikasiSheet = false,
  });

  @override
  State<BaseNav> createState() => _BaseNavState();
}

class _BaseNavState extends State<BaseNav> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex.clamp(0, 2);
    if (widget.openIdentifikasiSheet) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          showIdentifikasiSheet(context);
        }
      });
    }
  }

  void _selectTab(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      PageBeranda(onOpenAccountTab: () => _selectTab(2)),
      const PageListChat(),
      const PageAkunSaya(),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: IndexedStack(
        index: _selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          border: Border(
            top: BorderSide(color: AppColors.border, width: 1),
          ),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 64,
            child: Row(
              children: [
                _NavTab(
                  label: 'Beranda',
                  icon: Icons.home_outlined,
                  activeIcon: Icons.home,
                  selected: _selectedIndex == 0,
                  onTap: () => _selectTab(0),
                ),
                _NavTab(
                  label: 'Pesan',
                  icon: Icons.chat_bubble_outline,
                  activeIcon: Icons.chat_bubble,
                  selected: _selectedIndex == 1,
                  onTap: () => _selectTab(1),
                ),
                _NavTab(
                  label: 'Akun',
                  icon: Icons.person_outline,
                  activeIcon: Icons.person,
                  selected: _selectedIndex == 2,
                  onTap: () => _selectTab(2),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavTab extends StatelessWidget {
  final String label;
  final IconData icon;
  final IconData activeIcon;
  final bool selected;
  final VoidCallback onTap;

  const _NavTab({
    required this.label,
    required this.icon,
    required this.activeIcon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.primary : AppColors.textMuted;

    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 3),
                  decoration: BoxDecoration(
                    color:
                        selected ? AppColors.primarySoft : Colors.transparent,
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                  ),
                  child: Icon(
                    selected ? activeIcon : icon,
                    size: 22,
                    color: color,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  label,
                  style: AppText.micro.copyWith(
                    color: color,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
