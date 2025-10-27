import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../store/character_store.dart';
import '../../domain/entities/character.dart';
import '../widgets/character_card.dart';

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

    return Scaffold(
      appBar: AppBar(
        title: const Text('Futurama Characters'),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              setState(() {
                _selectedFilter = value;
              });
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'All', child: Text('All')),
              PopupMenuItem(value: 'Male', child: Text('Male')),
              PopupMenuItem(value: 'Female', child: Text('Female')),
            ],
            icon: const Icon(Icons.filter_list),
          ),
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
                          return CharacterCard(character: c);
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
