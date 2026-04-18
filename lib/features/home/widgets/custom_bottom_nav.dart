import 'package:flutter/material.dart';

class CustomBottomNav extends StatelessWidget {
  const CustomBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,

      alignment: Alignment.bottomCenter,
      children: [
        ClipPath(
          clipper: BottomNavClipper(),
          child: Container(
            height: 75,
            color: const Color(0xFFFF4B4B),
          ),
        ),

        // নেভিগেশন আইকন
        Positioned(
          bottom: 30,
          left: 0,
          right: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildIcon(Icons.home, true),
              _buildIcon(Icons.person_outline, false),
              const SizedBox(width: 80), //
              _buildIcon(Icons.history, false),
              _buildIcon(Icons.favorite_border, false),
            ],
          ),
        ),

        // ফ্লোটিং + বাটন
        Positioned(
          bottom: 42,
          child: Container(
            height: 68,
            width: 68,
            decoration: BoxDecoration(
              color: const Color(0xFFFF4B4B),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 5),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.25),
                  blurRadius: 15,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: const Icon(
              Icons.add,
              size: 36,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildIcon(IconData icon, bool isSelected) {
    return Icon(
      icon,
      size: 30,
      color: isSelected ? Colors.white : Colors.white,
    );
  }
}

// ================== স্মুথ Notch Clipper ==================
class BottomNavClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    double holeWidth = 82;
    double holeHeight = 35;
    double smoothEdge = 25;

    path.moveTo(0, 0);

    path.lineTo((size.width / 2) - (holeWidth / 2) - smoothEdge, 0);


    path.cubicTo(
      (size.width / 2) - (holeWidth / 2) - (smoothEdge / 2), 0,
      (size.width / 2) - (holeWidth / 2), 0,
      (size.width / 2) - (holeWidth / 2), holeHeight * 0.3,
    );

    // দ্বিতীয় কার্ভ: মূল গর্ত বা আর্চ (ফ্লোটিং বাটনের নিচে)
    path.arcToPoint(
      Offset((size.width / 2) + (holeWidth / 2), holeHeight * 0.3),
      radius: const Radius.circular(42),
      clockwise: false,
    );

    // তৃতীয় কার্ভ: গর্ত থেকে উঠে আবার সমতলে মিশে যাওয়া
    path.cubicTo(
      (size.width / 2) + (holeWidth / 2), 0,
      (size.width / 2) + (holeWidth / 2) + (smoothEdge / 2), 0,
      (size.width / 2) + (holeWidth / 2) + smoothEdge, 0,
    );

    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => true;
}