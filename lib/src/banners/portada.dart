import 'package:flutter/material.dart';
import 'package:myapp/src/globals/responsive_widget.dart';

class Portada extends ResponsiveWidget {
  const Portada({super.key});

  @override
  Widget buildDesktop(BuildContext context) {
    return const DesktopPortada();
  }

  @override
  Widget buildMobile(BuildContext context) {
    return const MobilePortada();
  }
}

class DesktopPortada extends StatelessWidget {
  const DesktopPortada({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 980,
      padding: const EdgeInsets.symmetric(horizontal: 40),
      decoration: const BoxDecoration(
        color: Color(0xFF0D0E15),
        image: DecorationImage(
          image: AssetImage("assets/images/portada.png"),
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFF0D0E15).withOpacity(0.85),
              const Color(0xFF1A1235).withOpacity(0.70),
              const Color(0xFF0D0E15).withOpacity(0.90),
            ],
          ),
        ),
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 40),
              Text(
                "Diseño de Software &\nExperiencias Digitales",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 56,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                  letterSpacing: -1,
                  height: 1.15,
                  shadows: [
                    Shadow(
                      color: Color(0x40000000),
                      offset: Offset(0, 4),
                      blurRadius: 12,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              MaxWidthBox(
                maxWidth: 650,
                child: Text(
                  "Especializado en construir ecosistemas web modernos, optimizados y de alto impacto. Transformo código complejo en interfaces fluidas que impulsan negocios al siguiente nivel.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 19,
                    color: Color(0xFF94A3B8),
                    height: 1.6,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              SizedBox(height: 50),
              Text(
                "TECNOLOGÍAS",
                style: TextStyle(
                  color: Color(0xFF475569),
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3,
                ),
              ),
              SizedBox(height: 20),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: [
                  TechBadge(label: "Flutter"),
                  TechBadge(label: "Dart"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MobilePortada extends StatelessWidget {
  const MobilePortada({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 150),
      decoration: const BoxDecoration(
        color: Color(0xFF0D0E15),
        image: DecorationImage(
          image: AssetImage("assets/images/portada.png"),
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF0D0E15).withOpacity(0.90),
              const Color(0xFF141125).withOpacity(0.80),
              const Color(0xFF0D0E15).withOpacity(0.95),
            ],
          ),
        ),
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 80),
              Text(
                "Diseño de Software &\nExperiencias Digitales",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                  letterSpacing: -0.5,
                  height: 1.2,
                ),
              ),
              SizedBox(height: 20),
              Text(
                "Especializado en construir ecosistemas web modernos, optimizados y de alto impacto. Transformo código complejo en interfaces fluidas que impulsan negocios al siguiente nivel.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: Color(0xFF94A3B8),
                  height: 1.5,
                ),
              ),
              SizedBox(height: 40),
              Text(
                "TECNOLOGÍAS",
                style: TextStyle(
                  color: Color(0xFF475569),
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
              SizedBox(height: 15),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: [
                  TechBadge(label: "Flutter"),
                  TechBadge(label: "Dart"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TechBadge extends StatelessWidget {
  final String label;
  const TechBadge({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B).withOpacity(0.4),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFF334155).withOpacity(0.6),
          width: 1,
        ),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFFE2E8F0),
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class MaxWidthBox extends StatelessWidget {
  final double maxWidth;
  final Widget child;
  const MaxWidthBox({super.key, required this.maxWidth, required this.child});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: child,
    );
  }
}
