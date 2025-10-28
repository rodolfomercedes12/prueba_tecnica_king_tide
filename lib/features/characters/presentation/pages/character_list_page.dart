import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../store/character_store.dart';
import '../../domain/entities/character.dart';
import '../widgets/character_card.dart';
import 'package:google_fonts/google_fonts.dart';

class CharacterListPage extends StatefulWidget {
  final CharacterStore store;

  const CharacterListPage({Key? key, required this.store}) : super(key: key);

  @override
  State<CharacterListPage> createState() => _CharacterListPageState();
}

class _CharacterListPageState extends State<CharacterListPage> {
  String _selectedFilter = 'All';
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    widget.store.fetchCharacters();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text;
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Character> _applyFilter(List<Character> characters) {
    var filtered = characters;

    if (_selectedFilter != 'All') {
      filtered = filtered
          .where((c) => c.gender.toLowerCase() == _selectedFilter.toLowerCase())
          .toList();
    }

    if (_searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
              (c) => c.name.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final store = widget.store;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Futurama Characters',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.black,
          actions: [
            IconButton(
              icon: const Icon(
                Icons.movie,
                color: Colors.white,
              ),
              onPressed: () => Navigator.pushNamed(context, '/movies'),
            ),
            Theme(
              data: Theme.of(context).copyWith(
                popupMenuTheme: PopupMenuThemeData(
                  color: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              child: PopupMenuButton<String>(
                onSelected: (value) {
                  setState(() {
                    _selectedFilter = value;
                  });
                },
                icon: const Icon(
                  Icons.filter_list,
                  color: Colors.white,
                ),
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: 'All',
                    child: Text(
                      'All',
                      style: GoogleFonts.lato(
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  PopupMenuItem(
                    value: 'Male',
                    child: Text(
                      'Male',
                      style: GoogleFonts.lato(
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  PopupMenuItem(
                    value: 'Female',
                    child: Text(
                      'Female',
                      style: GoogleFonts.lato(
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
        body: Observer(
          builder: (_) {
            if (store.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (store.errorMessage.isNotEmpty) {
              return Center(
                child: Text(
                  store.errorMessage,
                  style: const TextStyle(color: Colors.redAccent),
                ),
              );
            }

            final filteredCharacters = _applyFilter(store.characters);

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search characters...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: filteredCharacters.isEmpty
                      ? const Center(child: Text('No characters found'))
                      : ListView.builder(
                          padding: const EdgeInsets.all(12),
                          itemCount: filteredCharacters.length,
                          itemBuilder: (context, index) {
                            final c = filteredCharacters[index];
                            return FadeInLeft(
                                duration: Duration(milliseconds: 200 * index),
                                child: CharacterCard(character: c));
                          },
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
