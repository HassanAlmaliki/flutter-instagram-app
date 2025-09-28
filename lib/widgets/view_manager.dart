import 'package:flutter/material.dart';
import 'package:insagram_app/constants/SizeOfConfig.dart';
import '../constants/circular_image.dart';
import 'package:flutter_svg/svg.dart';
import '../screens/home_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/reels_screen.dart';
import '../screens/search_screen.dart';

class ViewManager extends StatefulWidget {
  const ViewManager({Key? key}) : super(key: key);

  @override
  _ViewManagerState createState() => _ViewManagerState();
}

class _ViewManagerState extends State<ViewManager> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
     SearchScreen(),
    const ReelsScreen(),
     ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        currentIndex: _currentIndex,
        elevation: 0,
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.black,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
        items: [
          const BottomNavigationBarItem(
            icon: Icon(
              Icons.home,
              size: 30,
              color: Colors.white,
            ),
            label: 'Home',
          ),
          const BottomNavigationBarItem(
            icon: Icon(
              Icons.search,
              size: 25,
              color: Colors.white,
            ),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/svg/reels.svg',
              width: getProportionalWidth(20),
              height: getProportionalHeight(20 ),
              color: Colors.white,
            ),
            label: 'Reels',
          ),
          const BottomNavigationBarItem(
            icon: Icon(
              Icons.favorite_border_outlined,
              size: 25,
              color: Colors.white,
            ),
            label: 'Activity',
          ),
           BottomNavigationBarItem(
            icon: CircularImage(
              imageUrl: 'assets/images/profile.jpg',
              height: getProportionalHeight(35),
              width: getProportionalWidth(35),
            ),
            label: 'Reels',
          ),
        ],
      ),
      body: SafeArea(
        child: IndexedStack(
          index: _currentIndex,
          children: _screens,
        ),
      ),
    );
  }
}
