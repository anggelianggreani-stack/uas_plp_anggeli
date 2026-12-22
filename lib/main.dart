import 'package:flutter/material.dart';
import 'navbar.dart';
import 'webmain.dart';
import 'mobilemain.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Portfolio - Anggeli Anggreani',
      theme: ThemeData(
        fontFamily: 'Sans-Serif',
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const PortfolioPage(),
    );
  }
}

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  // 0 = Home, 1 = Works, 2 = Blog, 3 = About, 4 = Contact
  int _activeIndex = 0;

  void _changePage(int index) {
    setState(() {
      _activeIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isMobile = constraints.maxWidth < 950;
        final bool isBlogPage = _activeIndex == 2;

        return Scaffold(
          appBar: isBlogPage
              ? null
              : NavBar(
            onPageChanged: _changePage,
            activeIndex: _activeIndex,
            isMobile: isMobile,
          ),

          drawer: MobileDrawer(
            onPageChanged: _changePage,
            isMobile: isMobile,
          ),

          body: isMobile
              ? MobileMain(
            activeIndex: _activeIndex,
            onBackFromBlog: () => _changePage(0),
          )
              : WebMain(
            activeIndex: _activeIndex,
            onBackFromBlog: () => _changePage(0),
          ),
        );
      },
    );
  }
}
