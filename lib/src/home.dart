import 'package:flutter/material.dart';
import 'package:myapp/src/banners/navbar.dart';
import 'package:myapp/src/banners/portada.dart';
import 'package:myapp/src/banners/footer.dart';
import 'package:myapp/src/banners/portada2.dart';

class HomePageScreenUi extends StatefulWidget {
  const HomePageScreenUi({super.key});

  @override
  State<HomePageScreenUi> createState() => _HomePageScreenUiState();
}

class _HomePageScreenUiState extends State<HomePageScreenUi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [Navbar(), Portada(), Portada2(), Footer()],
            ),
          ),
        ],
      ),
    );
  }
}
