import 'package:flutter/material.dart';
import 'package:myapp/src/globals/responsive_widget.dart';

class Footer extends ResponsiveWidget {
  const Footer({super.key});

  @override
  Widget buildDesktop(BuildContext context) {
    return const DesktopFooter();
  }

  @override
  Widget buildMobile(BuildContext context) {
    return const MobileFooter();
  }
}

class DesktopFooter extends StatelessWidget {
  const DesktopFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 900,
      decoration: const BoxDecoration(
        color: Color(0xFF0D0E15),
        image: DecorationImage(
          image: AssetImage("assets/images/Footer.png"),
          fit: BoxFit.cover,
          alignment: Alignment.center,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF0D0E15).withOpacity(0.40),
              const Color(0xFF1A1235).withOpacity(0.60),
              const Color(0xFF0D0E15).withOpacity(0.95),
            ],
          ),
        ),
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Spacer(flex: 7),
              Text(
                "Nevula.dev",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.5,
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Soporte técnico y ventas: +54 11 1234-5678",
                style: TextStyle(
                  color: Color(0xFF94A3B8),
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 25),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SocialIconBadge(icon: Icons.chat_bubble_outline),
                  SizedBox(width: 20),
                  SocialIconBadge(icon: Icons.camera_alt_outlined),
                  SizedBox(width: 20),
                  SocialIconBadge(icon: Icons.facebook_outlined),
                ],
              ),
              Spacer(flex: 1),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 60),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Cloud & Web Hosting",
                      style: TextStyle(
                        color: Color(0xFF6366F1),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 35),
            ],
          ),
        ),
      ),
    );
  }
}

class MobileFooter extends StatelessWidget {
  const MobileFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 250,
      decoration: const BoxDecoration(
        color: Color(0xFF0D0E15),
        image: DecorationImage(
          image: AssetImage("assets/images/Footer.png"),
          fit: BoxFit.cover,
          alignment: Alignment.center,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF0D0E15).withOpacity(0.50),
              const Color(0xFF141125).withOpacity(0.85),
            ],
          ),
        ),
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Spacer(flex: 4),

              // Tu caja invisible de control manual para medir el margen superior
              SizedBox(height: 130),

              Text(
                "Nevula.dev",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4),
              Text(
                "+54 11 1234-5678",
                style: TextStyle(color: Color(0xFF94A3B8), fontSize: 12),
              ),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SocialIconBadge(icon: Icons.chat_bubble_outline),
                  SizedBox(width: 15),
                  SocialIconBadge(icon: Icons.camera_alt_outlined),
                  SizedBox(width: 15),
                  SocialIconBadge(icon: Icons.facebook_outlined),
                ],
              ),
              Spacer(flex: 1),
              SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }
}

class SocialIconBadge extends StatelessWidget {
  final IconData icon;
  const SocialIconBadge({super.key, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B).withOpacity(0.4),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFF334155).withOpacity(0.6),
          width: 1,
        ),
      ),
      child: Icon(icon, color: const Color(0xFFE2E8F0), size: 20),
    );
  }
}
