import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:test/pages/seeker/seeker_search_page.dart';

class servicesComponent extends StatelessWidget {
  const servicesComponent(
      {super.key, required this.serviceName, required this.img, required this.color, required this.iconColor, required this.token});
  final String serviceName;
  final String img;
  final Color color;
  final Color iconColor;
  final String token;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => seekerSearchPage(
                  serviceName: serviceName,
                  serviceImage: img,
                  token: token,
                )));
      },
      child: Container(
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(11),
              child: AspectRatio(
                aspectRatio: 3 / 2, // Height greater than width (e.g., 1.5:1)
                child: Image.asset(img, fit: BoxFit.cover),
              ),
            ),
            SizedBox(height: 8), // Add spacing between image and text
            Text(
              serviceName,
              style: TextStyle(fontWeight: FontWeight.bold,fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
