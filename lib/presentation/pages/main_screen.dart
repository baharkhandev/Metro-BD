import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import 'scan_page.dart';
import 'fare_page.dart';
import 'schedule_page.dart';
import 'atm_list_page.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _page = 0;
  final GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();

  final List<Widget> _pages = [
    const FarePage(),
    const ScanPage(),
    const SchedulePage(),
    const ATMListPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_page],
      bottomNavigationBar: SafeArea(
        child: CurvedNavigationBar(
          key: _bottomNavigationKey,
          index: 0,
          height: 60.0,
          items: const <Widget>[
            Icon(Icons.calculate, size: 30, color: Colors.white),
            Icon(Icons.nfc, size: 30, color: Colors.white),
            Icon(Icons.schedule, size: 30, color: Colors.white),
            Icon(Icons.atm, size: 30, color: Colors.white),
          ],
          color: AppColors.primaryGreen,
          buttonBackgroundColor: AppColors.primaryGreen,
          backgroundColor: Colors.transparent,
          animationCurve: Curves.easeInOut,
          animationDuration: const Duration(milliseconds: 600),
          onTap: (index) {
            setState(() {
              _page = index;
            });
          },
          letIndexChange: (index) => true,
        ),
      ),
    );
  }
}
