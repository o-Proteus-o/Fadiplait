import 'package:fadiplait/Features/Screens/Chat/Presentation/chat_view_screen_on_main.dart';
import 'package:fadiplait/Features/Screens/Home/Presentation/home_view_screen.dart';
import 'package:fadiplait/Shared/Widgets/chip_widget.dart';
import 'package:flutter/material.dart';

class MainViewScreen extends StatefulWidget {
  const MainViewScreen({super.key});

  @override
  State<MainViewScreen> createState() => _MainViewScreenState();
}

class _MainViewScreenState extends State<MainViewScreen> {
  int _selectedIndex = 0;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  final List<Widget> _pages = [
    HomeViewScreen(),
    ChatViewScreenOnMain(),
    Center(child: Text("Groups")),
    Center(child: Text("Events")),
    Center(child: Text("Marketplace")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Image.asset("assets/Logo/logo.png", height: 40),
                  Spacer(),
                  IconButton(onPressed: () {}, icon: Icon(Icons.notifications)),
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, color: Color(0xff2E4C8C)),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              height: 46,
              child: Wrap(
                direction: Axis.horizontal,
                children: [
                  MediaChipNav(
                    fixedLabel: "Home",
                    scrollableLabels: const [
                      // "Feed",
                      "Chat",
                      "Groups",
                      "Events",
                      "Marketplace",
                    ],
                    onChanged: (index) {
                      _pageController.animateToPage(
                        index,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeOut,
                      );

                      setState(() {
                        _selectedIndex = index;
                      });
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                children: _pages,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
