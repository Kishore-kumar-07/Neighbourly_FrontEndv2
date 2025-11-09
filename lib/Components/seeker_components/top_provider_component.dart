import 'package:flutter/material.dart';
import 'package:test/pages/seeker/provider_details_page.dart';

class topProviderComponent extends StatelessWidget {
  const topProviderComponent({
    super.key,
    required this.name,
    required this.serviceName,
    required this.ratings,
    required this.index,
    required this.phoneNumber,
    required this.serviceDes,
    required this.experience,
    required this.token,
  });

  final String name;
  final String serviceName;
  final int ratings;
  final int index;
  final String phoneNumber;
  final String serviceDes;
  final String experience;
  final String token;

  @override
  Widget build(BuildContext context) {
    // Get the screen width to adjust sizes accordingly
    final double screenWidth = MediaQuery.of(context).size.width;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => providerDetailsPage(
              index: index,
              serviceImage: 'assets/connect.jpg',
              name: name,
              serviceName: serviceName,
              phoneNumber: phoneNumber,
              serviceDes: serviceDes,
              experience: experience,
              token: token, mail: "",
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              spreadRadius: 0.2,
              blurRadius: 2,
            )
          ],
        ),
        margin: EdgeInsets.only(right: 10),
        padding: EdgeInsets.all(10),
        width: screenWidth * 0.4,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.asset(
                  "assets/plumbing.jpg",
                  height: screenWidth * 0.25,
                  width: screenWidth * 0.35,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 10),
            Text(
              name,
              style: TextStyle(
                fontSize: screenWidth * 0.034,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  serviceName,
                  style: TextStyle(fontSize: screenWidth * 0.03),
                ),
                Row(
                  children: [
                    Icon(
                      Icons.star,
                      color: Color(0xff3b76f6),
                      size: screenWidth * 0.04,
                    ),
                    SizedBox(width: 3),
                    Text(
                      ratings.toString(),
                      style: TextStyle(fontSize: screenWidth * 0.035),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
