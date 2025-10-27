import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:prueba_tecnica_rodolfo/features/movies/domain/entities/movie.dart';

class MovieDetailPage extends StatelessWidget {
  final MovieDetail movie;

  const MovieDetailPage({Key? key, required this.movie}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          movie.title,
          style: GoogleFonts.lato(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 2,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (movie.poster.isNotEmpty)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      movie.poster,
                      width: 150,
                      height: 250,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                          const Icon(Icons.movie, size: 100),
                    ),
                  ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        movie.title,
                        style: GoogleFonts.lato(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      const SizedBox(height: 12),
                     
                      _buildField('Year', movie.year),
                      _buildField('Genre', movie.genre),
                      _buildField('Director', movie.director),
                      _buildField('Actors', movie.actors),
                      _buildField('Runtime', movie.runtime),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              'Description',
              style: GoogleFonts.lato(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              movie.plot,
              style: GoogleFonts.lato(fontSize: 15, color: Colors.grey[800]),
            ),
            const SizedBox(height: 24),
            Text(
              'Rating',
              style: GoogleFonts.lato(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                ..._buildStarRating(movie.rating),
                const SizedBox(width: 8),
                Text(
                  movie.rating.toStringAsFixed(1),
                  style: GoogleFonts.lato(
                    color: Colors.grey[700],
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: '$title: ',
              style: GoogleFonts.lato(
                fontWeight: FontWeight.bold,
                color: Colors.black87,
                fontSize: 16,
              ),
            ),
            TextSpan(
              text: value,
              style: GoogleFonts.lato(
                fontWeight: FontWeight.normal,
                color: Colors.grey[700],
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildStarRating(double rating) {
    const int maxStars = 10;
    final List<Widget> stars = [];
    for (int i = 1; i <= maxStars; i++) {
      if (rating >= i) {
      
        stars.add(const Icon(Icons.star, color: Colors.amber, size: 22));
      } else if (rating >= i - 0.5) {
       
        stars.add(const Icon(Icons.star_half, color: Colors.amber, size: 22));
      } else {
       
        stars.add(const Icon(Icons.star_border, color: Colors.amber, size: 22));
      }
    }
    return stars;
  }
}
