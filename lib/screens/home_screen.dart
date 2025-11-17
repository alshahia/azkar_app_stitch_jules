import 'package:azkar_app/models/azkar_model.dart';
import 'package:azkar_app/providers/favorites_provider.dart';
import 'package:azkar_app/services/azkar_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<Azkar>> _azkarFuture;
  int _currentIndex = 0;
  int _progress = 0;

  @override
  void initState() {
    super.initState();
    _azkarFuture = AzkarService().loadAzkar();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _progress = prefs.getInt('progress') ?? 0;
      _currentIndex = _progress;
    });
  }

  Future<void> _updateProgress(int newProgress) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _progress = newProgress;
    });
    await prefs.setInt('progress', newProgress);
  }

  void _nextAzkar(int total) {
    if (_currentIndex < total - 1) {
      setState(() {
        _currentIndex++;
      });
      _updateProgress(_currentIndex);
    }
  }

  void _previousAzkar() {
    if (_currentIndex > 0) {
      setState(() {
        _currentIndex--;
      });
      _updateProgress(_currentIndex);
    }
  }

  @override
  Widget build(BuildContext context) {
    final favoritesProvider = Provider.of<FavoritesProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Assalamu alaykum'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              // Navigate to settings
            },
          ),
        ],
      ),
      body: FutureBuilder<List<Azkar>>(
        future: _azkarFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No Azkar found.'));
          } else {
            final azkar = snapshot.data!;
            final currentAzkar = azkar[_currentIndex];
            final isFavorite =
                favoritesProvider.favoriteIds.contains(currentAzkar.id);

            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Text('Azkar of the Day: ${_currentIndex + 1} of ${azkar.length}'),
                  LinearProgressIndicator(
                    value: (_currentIndex + 1) / azkar.length,
                    backgroundColor: Colors.grey[300],
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(Color(0xFF4A908A)),
                  ),
                  const Spacer(),
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          Text(
                            currentAzkar.arabicText,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            currentAzkar.translation,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 18,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            currentAzkar.reference,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back),
                        onPressed: _previousAzkar,
                      ),
                      IconButton(
                        icon: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: isFavorite ? Colors.red : null,
                        ),
                        onPressed: () {
                          favoritesProvider.toggleFavorite(currentAzkar.id);
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.share),
                        onPressed: () {
                          // Share functionality
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.copy),
                        onPressed: () {
                          // Copy functionality
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.arrow_forward),
                        onPressed: () => _nextAzkar(azkar.length),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
