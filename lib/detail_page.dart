import 'package:flutter/material.dart';
import 'package:user_interface/calender_Page.dart';

class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F2B),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ---------------- TOP MAIN IMAGE ----------------
            ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
              child: Image.asset(
                "assets/images/canada.webp",
                height: 380,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 25),

            // ---------------- PROFILE LEFT + TEXT RIGHT ----------------
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // LEFT SIDE: PROFILE IMAGE + PINK BADGE
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      CircleAvatar(
                        radius: 42,
                        backgroundColor: Colors.white,
                        child: CircleAvatar(
                          radius: 38,
                          backgroundImage:
                          const AssetImage("assets/images/girl.webp"),
                        ),
                      ),

                      Positioned(
                        bottom: -2,
                        right: -2,
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                            color: Colors.pink,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.gps_fixed,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(width: 20),

                  // RIGHT SIDE: TEXTS
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Hosted by Trang",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        "Luxury, Lifestyle",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // ---------------- CARD SECTION ----------------
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF1F2A4D),
                    Color(0xFF1A1B3A),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ---------------- RATING ----------------
                  Row(
                    children: const [
                      Icon(Icons.star, color: Colors.white, size: 20),
                      SizedBox(width: 6),
                      Text(
                        "4.9",
                        style: TextStyle(color: Colors.white, fontSize: 17),
                      ),
                      SizedBox(width: 12),
                      Text(
                        "1,648 reviews",
                        style: TextStyle(color: Colors.white70, fontSize: 15),
                      ),
                      Spacer(),
                      Icon(Icons.verified, color: Colors.white, size: 20),
                      SizedBox(width: 6),
                      Text(
                        "Superhost",
                        style: TextStyle(color: Colors.white70, fontSize: 15),
                      ),
                    ],
                  ),

                  const SizedBox(height: 22),

                  // ---------------- LOCATION ----------------
                  Row(
                    children: const [
                      Icon(Icons.location_on,
                          color: Colors.white, size: 28),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          "1155 Rue Sherbrooke Ouest, Toronto, Canada H3A 2N3",
                          style:
                          TextStyle(color: Colors.white70, fontSize: 15),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // ---------------- BOOK NOW BUTTON ----------------


                  GestureDetector(
                    onTap: () {

                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => BookAvailableDatePage(priceText: '', initialRangeText: '',)
                      ));
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(40),
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFF4C53FF),
                            Color(0xFF1B2BFF),
                          ],
                        ),
                      ),
                      child: const Center(
                        child: Text(
                          "Book Now",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
