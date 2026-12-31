import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; //git

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff7f7f7),
      appBar: AppBar(
        backgroundColor: Colors.transparent,

        title: Row(
          children: [
            Text(
              "East Fort, Thrissur",
              style: GoogleFonts.montserrat(
                fontSize: 12,
                fontWeight: .w600,
                color: const Color(0xff1f2937),
              ),
            ),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 16,
              color: const Color(0xff9ca3af),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.bookmark_border),
            style: IconButton.styleFrom(backgroundColor: Colors.white),
          ),
          SizedBox(width: 8),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.notifications_none_rounded),
            style: IconButton.styleFrom(backgroundColor: Colors.white),
          ),
          SizedBox(width: 8),
        ]
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            RichText(
              text: TextSpan(
                text: 'All your Local Stores in',
                style: GoogleFonts.montserrat(
                  fontWeight: .bold,
                  fontSize: 20,
                  color: Color(0xff262626),
                ),
                children: <TextSpan>[
                  TextSpan(
                    text: ' One App',
                    style: GoogleFonts.montserrat(color: Color(0xff8aca11)),
                  ),
                ],
              ),
            ),
            SizedBox(height: 4),
            Text(
              "From groceries to gadgets, shop everything you need",
              style: GoogleFonts.montserrat(
                fontWeight: .w500,
                fontSize: 11,
                color: Color(0xffa6a6a6),
              ),
            ),
            SizedBox(height: 16,)
          ],
        ),
      ),
    );
  }
}
