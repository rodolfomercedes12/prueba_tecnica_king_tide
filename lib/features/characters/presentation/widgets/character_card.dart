import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../domain/entities/character.dart';
import 'package:http/http.dart' as http;

class CharacterCard extends StatelessWidget {
  final Character character;
  const CharacterCard({Key? key, required this.character}) : super(key: key);

  static final Map<String, bool> _imageCache = {};

  Future<bool> _checkImageExists(String url) async {
    if (_imageCache.containsKey(url)) return _imageCache[url]!;
    try {
      final response = await http.head(Uri.parse(url));
      final exists = response.statusCode == 200;
      _imageCache[url] = exists;
      return exists;
    } catch (_) {
      _imageCache[url] = false;
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: () => Navigator.pushNamed(
            context,
            '/detail',
            arguments: character,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                // Imagen del personaje
                FutureBuilder<bool>(
                  future: _checkImageExists(character.image),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Center(
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      );
                    }
                    if (snapshot.hasData && snapshot.data == true) {
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: CachedNetworkImage(
                          imageUrl: character.image,
                          width: 100,
                          height: 100,
                          fit: BoxFit.contain,
                        ),
                      );
                    } else {
                      return Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.person, color: Colors.grey),
                      );
                    }
                  },
                ),
                const SizedBox(width: 16),

                // Información del personaje
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        character.name,
                        style: GoogleFonts.lato(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Species: ${character.species}',
                        style: GoogleFonts.lato(
                            fontWeight: FontWeight.normal,
                            color: Colors.grey[700],
                            fontSize: 16,
                            fontStyle: FontStyle.italic),
                      ),
                      Text(
                        'Gender: ${character.gender}',
                        style: GoogleFonts.lato(
                            fontWeight: FontWeight.normal,
                            color: Colors.grey[700],
                            fontSize: 16,
                            fontStyle: FontStyle.italic),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right),
              ],
            ),
          ),
        ),
        const Divider(thickness: 1, height: 1),
      ],
    );
  }
}
