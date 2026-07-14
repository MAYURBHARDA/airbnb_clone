import 'package:flutter_riverpod/legacy.dart';

// StateProvider to keep track of which tab is currently selected in the BottomNavigationBar.
// 0 = Explore (Map), 1 = Wishlists, 2 = Trips, 3 = Messages, 4 = Profile
final navigationIndexProvider = StateProvider<int>((ref) => 0);
