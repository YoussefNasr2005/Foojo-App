import 'package:flutter/material.dart';

class FirstCategoryDetails extends StatelessWidget {
  const FirstCategoryDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Stack(children: [
              Image.asset('assets/images/topPhoto.jpg')
              // Positioned(child: )
              ]),
          ],
        ),
      ),
    );
  }
}
