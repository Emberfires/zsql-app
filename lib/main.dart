import 'package:flutter/material.dart';
import 'package:tdesign_flutter/tdesign_flutter.dart';
import 'screens/home_screen.dart';
import 'screens/service_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(const ZsqlApp());
}

class ZsqlApp extends StatelessWidget {
  const ZsqlApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '智拾清澜',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2196F3),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        fontFamily: 'PingFang SC',
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2196F3),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const MainNavigationScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      HomeScreen(onBookService: _navigateToServiceScreen),
      const ServiceScreen(),
      const ProfileScreen(),
    ];
  }

  void _navigateToServiceScreen() {
    setState(() {
      _currentIndex = 1;
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: TDBottomTabBar(
        TDBottomTabBarBasicType.text,
        navigationTabs: [
          TDBottomTabBarTabConfig(
            tabText: '主页',
            unselectedIcon: const Icon(TDIcons.home),
            selectedIcon: const Icon(TDIcons.home),
            onTap: () => _onItemTapped(0),
          ),
          TDBottomTabBarTabConfig(
            tabText: '服务',
            unselectedIcon: const Icon(TDIcons.app),
            selectedIcon: const Icon(TDIcons.app),
            onTap: () => _onItemTapped(1),
          ),
          TDBottomTabBarTabConfig(
            tabText: '我的',
            unselectedIcon: const Icon(TDIcons.user),
            selectedIcon: const Icon(TDIcons.user),
            onTap: () => _onItemTapped(2),
          ),
        ],
        useSafeArea: true,
        showTopBorder: true,
        currentIndex: _currentIndex,
        indicatorAnimation: TDBottomTabBarIndicatorAnimation.linear,
      ),
    );
  }
}
