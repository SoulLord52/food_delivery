import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

Widget buildPage(String image, String title, String desc) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
         ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(
            image,
            height: 350,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
      SizedBox(height: 15),
      Text(
        title,
        textAlign: TextAlign.center,
        style: GoogleFonts.workSans(
          fontWeight: FontWeight.bold,
          fontSize: 30,
        ),
      ),
      SizedBox(height: 10),
      Text(
        desc,
        textAlign: TextAlign.center,
        style: GoogleFonts.workSans(
          fontSize: 16,
          color: Colors.grey,
        ),
      ),
    ],
  );
}