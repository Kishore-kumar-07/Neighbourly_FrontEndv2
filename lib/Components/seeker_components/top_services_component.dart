import 'package:flutter/material.dart';

class topServicesComponent extends StatelessWidget {
  const topServicesComponent({super.key, required this.img, required this.description});
  final String img;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
         Stack(
           alignment: Alignment.topLeft,
           children: [
             Image.asset(img,fit: BoxFit.contain),
             Padding(
               padding: const EdgeInsets.only(left: 30,top: 30),
               child: Text(description,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20,color: Colors.black),),
             )
           ],
         )
        ],
      ),
      width: double.maxFinite,
      margin: EdgeInsets.all(10),
      decoration: BoxDecoration(
        // border: Border.all(color: Color(0xffc0c0c0)),
        borderRadius: BorderRadius.circular(15),

      ),

    );
  }
}
