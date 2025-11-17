import 'package:azkar_app/models/azkar_model.dart';
import 'package:azkar_app/screens/azkar_list_screen.dart';
import 'package:azkar_app/services/azkar_service.dart';
import 'package:flutter/material.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  late Future<List<Azkar>> _azkarFuture;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _azkarFuture = AzkarService().loadAzkar();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Azkar Categories'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Search for a category...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25.0),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[200],
              ),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Azkar>>(
              future: _azkarFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('No categories found.'));
                } else {
                  final azkar = snapshot.data!;
                  final categories = azkar
                      .map((a) => a.category)
                      .toSet()
                      .where((c) => c.toLowerCase().contains(_searchQuery.toLowerCase()))
                      .toList();
                  return ListView.builder(
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      final azkarInCategory =
                          azkar.where((a) => a.category == category).toList();
                      return ListTile(
                        leading: const Icon(Icons.menu_book,
                            color: Color(0xFF13EC5B)),
                        title: Text(category),
                        subtitle: Text('${azkarInCategory.length} Azkar'),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  AzkarListScreen(category: category),
                            ),
                          );
                        },
                      );
                    },
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
