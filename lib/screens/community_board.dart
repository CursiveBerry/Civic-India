import 'package:civic_indian/widgets/app_color.dart';
import 'package:civic_indian/screens/board_screen.dart';
import 'package:civic_indian/screens/map_screen.dart';
import 'package:civic_indian/screens/my_report_screen.dart';
import 'package:civic_indian/screens/profile_screen.dart';
import 'package:flutter/material.dart';

class CommunityBoard extends StatefulWidget {
  const CommunityBoard({super.key});

  @override
  State<CommunityBoard> createState() => _CommunityBoardState();
}

class _CommunityBoardState extends State<CommunityBoard> {
  int selectedTab = 0;
  List<Widget> listTab = [BoardScreen(), MapScreen(), MyReportScreen(), ProfileScreen()];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: kBackground,
        appBar: AppBar(
          leading: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              height: 4,
              width: 4,
              decoration: BoxDecoration(
                border: BoxBorder.all(color: kPrimarySoft),
                borderRadius: BorderRadius.circular(8),
                color: kPrimary,
              ),
            ),
          ),
          title: Text(
            'Civic India',
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(fontSize: 24),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: kBorder, width: .8),
                  borderRadius: BorderRadius.circular(40),
                ),
                child: IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.notifications_none_outlined, color: kPrimary),
                ),
              ),
            ),
          ],
        ),
      
        body: IndexedStack(
          index: selectedTab,
          children: listTab,
        ),
      
        bottomNavigationBar: BottomNavigationBar(
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home_outlined,), label: 'Board'),
            BottomNavigationBarItem(icon: Icon(Icons.map_sharp), label: 'Map'),
            BottomNavigationBarItem(icon: Icon(Icons.menu_rounded), label: 'My Report'),
            BottomNavigationBarItem(icon: Icon(Icons.person_outline_outlined), label: 'Profile')
          ],
          selectedItemColor: kPrimary,
          selectedFontSize: 8,
          selectedLabelStyle: TextStyle(fontWeight: FontWeight(800)),
          showSelectedLabels: true,
          selectedIconTheme: IconThemeData(size: 28),
          unselectedItemColor: kTextMuted,
          unselectedFontSize: 8,
          showUnselectedLabels: true,
          unselectedIconTheme: IconThemeData(size: 24),
          onTap: (value) {
            selectedTab = value;
            setState(() {
              
            });
          },
          currentIndex: selectedTab,
        ),
      ),
    );
  }
}
