import 'package:carousel_slider/carousel_options.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

import 'top_services_component.dart';


class seekerLandingPage extends StatefulWidget {
  const seekerLandingPage({super.key});

  @override
  State<seekerLandingPage> createState() => _seekerLandingPageState();
}

class _seekerLandingPageState extends State<seekerLandingPage> {
  final Items = [
   topServicesComponent(img: "assets/baking-transformed.jpeg", description: 'Help is at your\n Fingertips',),
   // topServicesComponent(img: "assets/waste.png",description: ''),
   // topServicesComponent(img: "assets/waste1.webp",description: ''),
   // topServicesComponent(img: "assets/baking-transformed.jpeg",description: 'Page 4'),
  ];
  var currIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Text("Top Services",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
          SingleChildScrollView(
            child: Column(
              children: [
                CarouselSlider(items: Items, options: CarouselOptions(
                    // autoPlay: true,
                    height: MediaQuery.of(context).size.height*0.42,
                    padEnds: false,
                    enableInfiniteScroll: true,
                    viewportFraction: 1.1,
                    onPageChanged: (index,reason){
                      currIndex = index;
                    }
                ))
              ],
            ),
          )
        ],
      ),
    );
  }
}
