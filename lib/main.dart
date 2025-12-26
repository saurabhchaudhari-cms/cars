import 'package:flutter/material.dart';

void main() {
  runApp(const TharApp());
}

class AppColors {
  // A slightly lighter dark background to make shadows pop
  static const Color background = Color(0xFF1E1F24);
  static const Color accentRedStart = Color(0xFFD92E2E);
  static const Color accentRedEnd = Color(0xFFEF4444);
  static const Color textGrey = Color(0xFF8E8E93);
  static const Color textWhite = Colors.white;
}

class TharApp extends StatelessWidget {
  const TharApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mahindra Thar UI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: AppColors.background,
      ),
      home: const CarDetailsScreen(),
    );
  }
}

class CarDetailsScreen extends StatelessWidget {
  const CarDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. Scrollable Content
          SingleChildScrollView(
            // Add ample padding at bottom so navigation bar doesn't cover content
            padding: const EdgeInsets.only(bottom: 120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                const CustomAppBar(),

                // Placeholder for Car Image
                const HeroImageSection(),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const FuelTypeToggle(),
                      const SizedBox(height: 24),
                      const Text(
                        "AX Optional Petrol RWD",
                        style: TextStyle(
                          color: AppColors.textWhite,
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // 2. The Specs Grid (Where the cards live)
                      const SpecsGrid(),

                      const SizedBox(height: 30),
                      const BookNowButton(),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // 3. Floating Bottom Nav Bar
          const Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: CustomBottomNavBar(),
          ),
        ],
      ),
    );
  }
}

// --- CORE WIDGET: THE 3D CARD ---

class SpecCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const SpecCard({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    // Calculate a flexible width (3 cards per row)
    final double cardWidth = (MediaQuery.of(context).size.width - 48 - 30) / 3;

    return Container(
      width: cardWidth,
      // REMOVED FIXED HEIGHT to prevent "Bottom Overflowed" error.
      // Using padding to control vertical size instead.
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(20),
        // The Subtle Gradient creates the "Convex" shape (bulging out)
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.background.withOpacity(0.9), // Lighter top-left
            Colors.black.withOpacity(0.8), // Darker bottom-right
          ],
          stops: const [0.1, 0.9],
        ),
        boxShadow: [
          // 1. LIGHT SHADOW (Top-Left)
          // Soft, diffuse white glow to look like light hitting the edge
          BoxShadow(
            color: Colors.white.withOpacity(0.05), // Very subtle white
            offset: const Offset(-5, -5), // Move up and left
            blurRadius: 10, // Soften it
            spreadRadius: 1,
          ),
          // 2. DARK SHADOW (Bottom-Right)
          // Deep black shadow to create the "lift"
          BoxShadow(
            color: Colors.black.withOpacity(0.5), // Dark black
            offset: const Offset(5, 5), // Move down and right
            blurRadius: 10, // Soften it
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        // Minimize sizes to fit content snugly
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: AppColors.textWhite, size: 26),
          const SizedBox(height: 12),
          Text(
            label,
            textAlign: TextAlign.center,
            // Allow text to wrap if needed, avoiding horizontal overflow
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.textGrey,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.textWhite,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

// --- OTHER COMPONENTS ---

class SpecsGrid extends StatelessWidget {
  const SpecsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            SpecCard(
              icon: Icons.wrap_text_rounded,
              label: "Transmission",
              value: "Manual",
            ),
            SpecCard(icon: Icons.bolt_rounded, label: "Power", value: "112kW"),
            SpecCard(
              icon: Icons.chair_rounded,
              label: "Seating capacity",
              value: "4 seater",
            ),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            SpecCard(
              icon: Icons.local_gas_station_rounded,
              label: "Fuel type",
              value: "Petrol",
            ),
            SpecCard(
              icon: Icons.settings_suggest_rounded,
              label: "Drive",
              value: "4 wheel",
            ),
            SpecCard(
              icon: Icons.radio_button_on_rounded,
              label: "Brake system",
              value: "ABC",
            ),
          ],
        ),
      ],
    );
  }
}

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildNeuButton(Icons.arrow_back_ios_new_rounded),
          const Text(
            "THAR",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.5,
            ),
          ),
          _buildNeuButton(Icons.settings_outlined),
        ],
      ),
    );
  }

  Widget _buildNeuButton(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.background,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.white.withOpacity(0.05),
            offset: const Offset(-4, -4),
            blurRadius: 10,
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            offset: const Offset(4, 4),
            blurRadius: 10,
          ),
        ],
      ),
      child: Icon(icon, color: AppColors.textWhite, size: 20),
    );
  }
}

class HeroImageSection extends StatelessWidget {
  const HeroImageSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      width: double.infinity,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.directions_car_filled_rounded,
              size: 140,
              color: AppColors.accentRedEnd,
            ),
            const SizedBox(height: 10),
            const Text(
              "Image Placeholder",
              style: TextStyle(color: AppColors.textGrey),
            ),
          ],
        ),
      ),
    );
  }
}

class FuelTypeToggle extends StatelessWidget {
  const FuelTypeToggle({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: const Color(0xFF101113),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.black.withOpacity(0.2), width: 1),
      ),
      child: Row(
        children: [
          // --- PETROL BUTTON (Popped Out) ---
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                gradient: const LinearGradient(
                  colors: [AppColors.accentRedStart, AppColors.accentRedEnd],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.6),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: const Text(
                "Petrol",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Colors.white,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),

          // --- DIESEL BUTTON (Dented/Sunken) ---
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                // Dark base color for the dent
                color: const Color(0xFF0A0B0D),
                // Inner shadow gradient to create depth
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.black.withOpacity(0.8), // Dark at top-left (shadow)
                    const Color(0xFF0A0B0D), // Base color in middle
                    // Colors.white.withOpacity(
                    //   0.0002,
                    // ), // Subtle highlight at bottom-right
                  ],
                  stops: const [0.0, 0.1],
                ),
                // Inner shadows using multiple box shadows
                boxShadow: [
                  // Dark inner shadow (top-left) - creates the "pressed in" look
                  BoxShadow(
                    color: Colors.black.withOpacity(0.8),
                    blurRadius: 8,
                    offset: const Offset(3, 3), // Inward from top-left
                    spreadRadius: -2,
                  ),
                  // Light inner shadow (bottom-right) - creates depth
                  BoxShadow(
                    color: Colors.white.withOpacity(0.03),
                    blurRadius: 6,
                    offset: const Offset(-2, -2), // Inward from bottom-right
                    spreadRadius: -2,
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: const Text(
                "Diesel",
                style: TextStyle(
                  color: Color(0xFF4A4A4F), // Darker grey for sunken effect
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BookNowButton extends StatelessWidget {
  const BookNowButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: const LinearGradient(
          colors: [AppColors.accentRedStart, AppColors.accentRedEnd],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.accentRedEnd.withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Center(
        child: const Text(
          "Book now",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Container(
            height: 80,
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(40),
                topRight: Radius.circular(40),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.6),
                  blurRadius: 20,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(
                    Icons.directions_car_filled_rounded,
                    color: AppColors.accentRedEnd,
                    size: 30,
                  ),
                  Icon(
                    Icons.person_outline_rounded,
                    color: AppColors.textGrey,
                    size: 30,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 0,
            child: Container(
              height: 65,
              width: 65,
              decoration: BoxDecoration(
                color: AppColors.background,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.6),
                    blurRadius: 10,
                    offset: const Offset(3, 3),
                  ),
                  BoxShadow(
                    color: Colors.white.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(-3, -3),
                  ),
                ],
              ),
              child: Center(
                child: Icon(
                  Icons.grid_view_rounded,
                  color: AppColors.accentRedEnd,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
