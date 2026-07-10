import 'package:flutter/material.dart';
import 'package:myapp/src/globals/responsive_widget.dart';

class Portada2 extends ResponsiveWidget {
  const Portada2({super.key});

  @override
  Widget buildDesktop(BuildContext context) {
    return const DesktopPortada2();
  }

  @override
  Widget buildMobile(BuildContext context) {
    return const MobilePortada2();
  }
}

class DesktopPortada2 extends StatelessWidget {
  const DesktopPortada2({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 650,
      padding: const EdgeInsets.symmetric(horizontal: 40),
      decoration: const BoxDecoration(
        color: Color(0xFF0D0E15),
        image: DecorationImage(
          image: AssetImage("assets/images/seccion.png"),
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
              SizedBox(height: 20),
              Text(
                "Soluciones Web de Alto Impacto",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 45,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                  letterSpacing: -1,
                  shadows: [
                    Shadow(
                      color: Color(0x40000000),
                      offset: Offset(0, 4),
                      blurRadius: 12,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 25),
              Text(
                "Transformo tus ideas en plataformas digitales rápidas, modernas y completamente optimizadas.\nElevá la presencia online de tu negocio con código limpio y diseño a medida.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFF94A3B8),
                  height: 1.5,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 45),
              Wrap(
                spacing: 24,
                runSpacing: 24,
                alignment: WrapAlignment.center,
                children: [
                  ProductCard(
                    icon: Icons.language,
                    title: "Páginas Web",
                    description: "Sitios corporativos y landing pages de alta conversión.",
                  ),
                  ProductCard(
                    icon: Icons.phone_android,
                    title: "Aplicaciones Móviles",
                    description: "Experiencias nativas e intuitivas para iOS y Android.",
                  ),
                  ProductCard(
                    icon: Icons.sports_esports,
                    title: "Videojuegos",
                    description: "Desarrollo interactivo multiplataforma basado en Flutter & Dart.",
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MobilePortada2 extends StatelessWidget {
  const MobilePortada2({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 650,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: const BoxDecoration(
        color: Color(0xFF0D0E15),
        image: DecorationImage(
          image: AssetImage("assets/images/seccion.png"),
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
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 30),
                const Text(
                  "Soluciones Web de Alto Impacto",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 15),
                const Text(
                  "Transformo tus ideas en plataformas digitales rápidas, modernas y optimizadas.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: Color(0xFF94A3B8),
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 30),
                const Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  alignment: WrapAlignment.center,
                  children: [
                    ProductCard(
                      icon: Icons.language,
                      title: "Páginas Web",
                      description: "Sitios corporativos a medida.",
                    ),
                    ProductCard(
                      icon: Icons.phone_android,
                      title: "Aplicaciones",
                      description: "Apps móviles fluidas.",
                    ),
                    ProductCard(
                      icon: Icons.sports_esports,
                      title: "Videojuegos",
                      description: "Estructuras interactivas en Dart.",
                    ),
                  ],
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const ProductCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B).withOpacity(0.4),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF334155).withOpacity(0.6),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: const Color(0xFF6366F1),
            size: 32,
          ),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF94A3B8),
              fontSize: 13,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}