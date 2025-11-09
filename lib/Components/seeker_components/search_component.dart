import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class searchComponent extends StatelessWidget {
  const searchComponent({super.key, required this.name, required this.experience, required this.service, required this.rating, required this.image});
  final String name;
  final String experience;
  final String service;
  final String rating;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              spreadRadius: 0.2,
              blurRadius: 2
            )
          ]
        ),
        child:Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ClipRRect(borderRadius: BorderRadius.circular(15),child: Image.asset(image,height: 100,)),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(name,style: TextStyle(fontWeight: FontWeight.bold),),
                Text(service),
                Text("$experience+ years",style: TextStyle(color: Colors.grey.shade400),),
                Row(
                  children: [
                    Icon(Icons.star),
                    Text(rating),
                  ],
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
