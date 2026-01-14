import 'package:flutter/material.dart';
import 'package:shared/ui/app_scroll_behavior.dart';

import './content/song.dart';
import './content/home.dart';
import './content/numerology.dart';
import './content/product_info.dart';
import './fluid_nav_bar.dart';

class FluidNavBarDemo extends StatefulWidget {
  @override
  State createState() {
    return _FluidNavBarDemoState();
  }
}

class _FluidNavBarDemoState extends State {
  Widget _child = HomeContent();

  @override
  Widget build(context) {
    // Build a simple container that switches content based of off the selected navigation item
    return MaterialApp(
      scrollBehavior: AppScrollBehavior(),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Color(0xFF75B7E1),
        extendBody: true,
        body: _child,
        bottomNavigationBar: FluidNavBar(onChange: _handleNavigationChange),
      ),
    );
  }

  void _handleNavigationChange(int index) {
    setState(() {
      // Tab order: Song (0) → Home (1) → Numerology (2) → Product Info (3)
      switch (index) {
        case 0:
          _child = SongContent();
          break;
        case 1:
          _child = HomeContent();
          break;
        case 2:
          _child = NumerologyContent();
          break;
        case 3:
          _child = ProductInfoContent();
          break;
      }
      _child = AnimatedSwitcher(
        switchInCurve: Curves.easeOut,
        switchOutCurve: Curves.easeIn,
        duration: Duration(milliseconds: 500),
        child: _child,
      );
    });
  }
}
