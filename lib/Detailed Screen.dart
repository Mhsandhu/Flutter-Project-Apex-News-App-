import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DetailScreen extends StatefulWidget {
  final String title;
  final String description;
  final String image; // 'Image' ka 'i' small rakha hai (coding convention)
  final String source; // Picture jaisa design banane ke liye add kiya
  final String date;   // Picture jaisa design banane ke liye add kiya

  const DetailScreen({
    super.key,
    required this.title,
    required this.image,
    required this.description,
    required this.source,
    required this.date,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height * 1;
    final width = MediaQuery.sizeOf(context).width * 1;

    return Scaffold(
      backgroundColor: Colors.white,

      // Yeh line image ko AppBar ke peechay aur top tak le kar jayegi
      extendBodyBehindAppBar: true,

      appBar: AppBar(
        backgroundColor: Colors.transparent, // AppBar ko transparent kar diya
        elevation: 0,
        // Agar image white hai toh back icon black rakhne ke liye:
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      body: Stack(
        children: [

          // 1. Peechay wali Image (Top 45% of screen)
          SizedBox(
            height: height * 0.45,
            width: width,
            child: CachedNetworkImage(
              imageUrl: widget.image,
              fit: BoxFit.cover,
              placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
              errorWidget: (context, url, error) => Container(
                color: Colors.grey.shade200,
                child: const Icon(Icons.broken_image, size: 50, color: Colors.grey),
              ),
            ),
          ),

          // 2. Oopar aane wala White Content Card
          Container(
            // Image ke thora neeche se white card shuru hoga
            margin: EdgeInsets.only(top: height * 0.4),
            height: height * 0.6,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
            ),

            // ListView taake lamba text scroll ho sake
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
              children: [

                // News Title
                Text(
                  widget.title,
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 15),

                // Source aur Date wali Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.source,
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        color: Colors.blue,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      widget.date,
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                // News Description
                Text(
                  widget.description,
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    color: Colors.black87,
                    height: 1.6, // Text lines ke darmiyan space
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}