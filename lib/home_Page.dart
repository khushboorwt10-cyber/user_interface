import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';
import 'package:user_interface/detail_page.dart';
import 'package:user_interface/drawer.dart';

class TravelHomePage extends StatefulWidget {
  const TravelHomePage({super.key});

  @override
  State<TravelHomePage> createState() => _TravelHomePageState();
}

class _TravelHomePageState extends State<TravelHomePage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  // value 0 = closed, 1 = open
  bool get _isOpen => _ctrl.status == AnimationStatus.completed || _ctrl.value > 0.0;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 420),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _toggleMenu() {
    if (_ctrl.isCompleted) {
      _ctrl.reverse();
    } else {
      _ctrl.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.of(context).size.width;
    final menuWidth = screenW * 0.78;

    return Scaffold(
      // keep scaffold background nearly black
      backgroundColor: const Color(0xFF07070B),
      bottomNavigationBar: _bottomNavBar(),
      body: Stack(
        children: [
          // 1) Left menu panel
          AnimatedBuilder(
            animation: _ctrl,
            builder: (context, child) {
              // slide from -menuWidth .. 0
              final slide = -menuWidth * (1 - _ctrl.value);
              // slight scale in for menu when open
              final scale = 0.95 + 0.05 * _ctrl.value;
              return Transform.translate(
                offset: Offset(slide, 0),
                child: Transform.scale(
                  scale: scale,
                  alignment: Alignment.centerRight,
                  child: SizedBox(
                    width: menuWidth,
                    child: const GlassMenuDrawer(),
                  ),
                ),
              );
            },
          ),

          // 2) Main content with transform
          AnimatedBuilder(
            animation: _ctrl,
            builder: (context, child) {
              // main page moves to right and scales down a little and rotates on Y axis slightly
              final translateX = MediaQuery.of(context).size.width * 0.65 * _ctrl.value;
              final scale = 1.0 - 0.08 * _ctrl.value;
              final rotateY = -0.12 * _ctrl.value; // radians, small angle for subtle 3D

              return Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()
                  ..translate(translateX)
                  ..scale(scale)
                  ..setEntry(3, 2, 0.001) // perspective
                  ..rotateY(rotateY),
                child: _mainPageContent(),
              );
            },
          ),

          // 3) Background overlay + dismiss tap when menu open
          // 3) Background overlay + dismiss tap when menu open
          AnimatedBuilder(
            animation: _ctrl,
            builder: (context, child) {
              final opacity = 0.45 * _ctrl.value;
              if (_ctrl.value == 0.0) return const SizedBox.shrink();
              return GestureDetector(
                onTap: _toggleMenu,
                child: Container(
                  color: Colors.black.withOpacity(opacity),
                ),
              );
            },
          ),

        ],
      ),
    );
  }

  // Extract main page content to keep AnimatedBuilder tidy
  Widget _mainPageContent() {
    return Container(
      // dark-blue / black gradient like screenshot
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF0B0E17),
            Color(0xFF141A2F),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          child: Column(
            children: [
              _topSearchRow(), // menu button is wired here
              const SizedBox(height: 18),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.only(bottom: 24),
                  children: [
                    _travelCard(
                      imagePath: 'assets/images/canada.webp',
                    ),
                    const SizedBox(height: 20),
                    _travelCard(
                      imagePath: 'assets/images/spiral.webp',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _topSearchRow() {
    return Row(
      children: [
        // Replace container with clickable menu button
        GestureDetector(
          onTap: _toggleMenu,
          behavior: HitTestBehavior.opaque,
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0x1AFFFFFF),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.35),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: const Icon(Icons.menu, color: Colors.white70),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            height: 46,
            decoration: BoxDecoration(
              color: const Color(0xFF11131B),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: const Color(0xFF222732)),
            ),
            child: Row(
              children: const [
                SizedBox(width: 12),
                Icon(Icons.search, color: Colors.white38),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Where to?',
                    style: TextStyle(color: Colors.white38, fontSize: 15),
                  ),
                ),
                Icon(Icons.mic, color: Colors.white38),
                SizedBox(width: 12),
              ],
            ),
          ),
        )
      ],
    );
  }
  Widget _travelCard({required String imagePath}) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) =>  DetailsPage()),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF0E1220),
          borderRadius: BorderRadius.circular(26),
          boxShadow: const [
            BoxShadow(
              color: Color(0x90000000),
              blurRadius: 18,
              offset: Offset(0, 8),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(26),
                    topRight: Radius.circular(26),
                  ),
                  child: Image.asset(
                    imagePath,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                // rating badge
                // rating badge (rounded & attached to card)
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Container(
                      width: 110, // 👈 FIXED WIDTH to keep sides straight
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      decoration: const BoxDecoration(
                        color: Color(0xFF2E3A66),
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(18), // 👈 Small bottom round
                          bottomRight: Radius.circular(18),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.star, size: 16, color: Color(0xFF00F0FF)),
                          SizedBox(width: 6),
                          Text(
                            "4.1 (1,648)",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),





                // heart
                Positioned(
                  top: 14,
                  right: 14,
                  child: Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F1726),
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFF2B2F3A)),
                    ),
                    child: const Icon(Icons.favorite,
                        color: Colors.white70, size: 20),
                  ),
                ),
              ],
            ),

            Transform.translate(
              offset: const Offset(0, -18),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(18, 22, 18, 18),
                      decoration: BoxDecoration(
                        color: const Color(0xFF121427).withOpacity(0.55),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: const Color(0x22304662),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Toronto, Canada',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 14),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _infoTile('COST', '\$200 CAD / night'),
                              _infoTile('DISTANCE', '257km',
                                  icon: Ionicons.navigate_outline),
                              _infoTile('AVAILABLE', 'Oct 24 - 26',
                                  icon: Ionicons.calendar_outline),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }


  Widget _infoTile(String title, String value, {IconData? icon}) {
    const titleStyle = TextStyle(
      color: Color(0xFFB8C0D6),
      fontSize: 11,
      letterSpacing: 1.0,
      fontWeight: FontWeight.w600,
    );

    const valueStyle = TextStyle(
      color: Colors.white,
      fontSize: 13,
      fontWeight: FontWeight.w600,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: titleStyle),
        const SizedBox(height: 6),
        Row(
          children: [
            if (icon != null) ...[
              Icon(icon, size: 16, color: const Color(0xFF00F0FF)),
              const SizedBox(width: 8),
            ],
            Text(value, style: valueStyle),
          ],
        )
      ],
    );
  }

  Widget _bottomNavBar() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
      decoration: const BoxDecoration(
        color: Color(0xFF0E1220),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(28),
          topRight: Radius.circular(28),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // glowing active icon
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF012A6F), Color(0xFF044BFF)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                    color: const Color(0xFF00CFFF).withOpacity(0.25),
                    blurRadius: 18,
                    spreadRadius: 2),
              ],
            ),
            child: const Center(
              child: Icon(
                Ionicons.radio_button_on_outline,
                color: Colors.white,
                size: 26,
              ),
            ),
          ),

          // other icons
          const Icon(Ionicons.airplane_outline, color: Color(0xFFBFC8E0)),
          const Icon(Ionicons.heart_outline, color: Color(0xFFBFC8E0)),
          const Icon(Ionicons.menu_outline, color: Color(0xFFBFC8E0)),
        ],
      ),
    );
  }
}
