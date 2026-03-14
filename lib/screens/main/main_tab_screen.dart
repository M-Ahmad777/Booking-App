import 'package:pixel_snap/cupertino.dart';
import '../../core/theme.dart';
import '../home/home_screen.dart';
import '../search/search_screen.dart';
import '../bookings/bookings_screen.dart';
import '../profile/profile_screen.dart';
import '../../core/constants.dart';

class MainTabScreen extends StatefulWidget {
  const MainTabScreen({super.key});

  @override
  State<MainTabScreen> createState() => _MainTabScreenState();
}

class _MainTabScreenState extends State<MainTabScreen> {
  int _index = 0;

  static const _tabs = [
    HomeScreen(),
    SearchScreen(),
    BookingsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        backgroundColor: kSurface,
        activeColor: kBlue,
        inactiveColor: kTextDim,
        iconSize: 22,
        height: kTabBarHeight,
        border: const Border(
          top: BorderSide(color: kBorder, width: 0.5),
        ),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.house_fill),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.search),
            label: 'Explore',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.bookmark_fill),
            label: 'Bookings',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.person_crop_circle_fill),
            label: 'Profile',
          ),
        ],
      ),
      tabBuilder: (_, i) {
        switch (i) {
          case 0: return const HomeScreen();
          case 1: return const SearchScreen();
          case 2: return const BookingsScreen();
          case 3: return const ProfileScreen();
          default: return const HomeScreen();
        }
      },
    );
  }
}