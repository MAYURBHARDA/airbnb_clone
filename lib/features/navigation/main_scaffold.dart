import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'navigation_provider.dart';
import '../map/home_screen.dart';
import 'wishlists_screen.dart';

class MainScaffold extends ConsumerWidget {
  const MainScaffold({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the current selected tab index
    final currentIndex = ref.watch(navigationIndexProvider);

    // List of screens for each tab
    final List<Widget> screens = [
      const HomeScreen(), // Our complex Map and Bottom Sheet screen
      const WishlistsScreen(), // The new Wishlists screen
      const Center(child: Text('Trips (Coming Soon)')),
      const Center(child: Text('Messages (Coming Soon)')),
      const Center(child: Text('Profile (Coming Soon)')),
    ];

    return Scaffold(
      // The body changes based on the selected tab
      body: IndexedStack(index: currentIndex, children: screens),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          // Update the global state when a tab is tapped
          ref.read(navigationIndexProvider.notifier).state = index;
        },
        type: BottomNavigationBarType.fixed, // Required when having more than 3 items
        selectedItemColor: const Color(0xFFFF385C), // Airbnb Red
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 12),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Explore'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), activeIcon: Icon(Icons.favorite), label: 'Wishlists'),
          BottomNavigationBarItem(icon: Icon(Icons.airplanemode_active), label: 'Trips'),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), activeIcon: Icon(Icons.chat_bubble), label: 'Messages'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
