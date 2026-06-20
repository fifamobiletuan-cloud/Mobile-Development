import 'package:flutter/material.dart';
import '../widgets/common_widgets.dart';
import '../state/app_state.dart';
import 'home_screen.dart';
import 'shop_screen.dart';
import 'bag_screen.dart';
import 'favorites_screen.dart';
import 'profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => MainScreenState();
}

class MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  final _state = AppState();
  final GlobalKey<NavigatorState> _shopNavigatorKey = GlobalKey<NavigatorState>();
  final GlobalKey<NavigatorState> _profileNavigatorKey = GlobalKey<NavigatorState>();
  late final List<Widget> _screens;

  void switchTab(int index) {
    setState(() => _currentIndex = index);
  }

  @override
  void initState() {
    super.initState();
    _screens = [
      const HomeScreen(),
      Navigator(
        key: _shopNavigatorKey,
        onGenerateRoute: (settings) {
          return MaterialPageRoute(builder: (context) => const ShopScreen());
        },
      ),
      const BagScreen(),
      const FavoritesScreen(),
      Navigator(
        key: _profileNavigatorKey,
        onGenerateRoute: (settings) {
          return MaterialPageRoute(builder: (context) => const ProfileScreen());
        },
      ),
    ];
  }



  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _state,
      builder: (context, _) {
        return PopScope(
          canPop: _currentIndex == 0,
          onPopInvoked: (didPop) async {
            if (didPop) return;
            if (_currentIndex == 1 && _shopNavigatorKey.currentState?.canPop() == true) {
              _shopNavigatorKey.currentState!.pop();
              return;
            }
            if (_currentIndex == 4 && _profileNavigatorKey.currentState?.canPop() == true) {
              _profileNavigatorKey.currentState!.pop();
              return;
            }
            if (_currentIndex != 0) {
              setState(() => _currentIndex = 0);
            }
          },
          child: Scaffold(
          body: IndexedStack(index: _currentIndex, children: _screens),
          bottomNavigationBar: BottomNavBar(
            currentIndex: _currentIndex,
            onTap: (i) {
              if (i == 1 && _currentIndex == 1 && _shopNavigatorKey.currentState?.canPop() == true) {
                _shopNavigatorKey.currentState!.popUntil((route) => route.isFirst);
              }
              if (i == 4 && _currentIndex == 4 && _profileNavigatorKey.currentState?.canPop() == true) {
                _profileNavigatorKey.currentState!.popUntil((route) => route.isFirst);
              }
              setState(() => _currentIndex = i);
            },
            cartCount: _state.cartCount,
          ),
          ),
        );
      },
    );
  }
}
