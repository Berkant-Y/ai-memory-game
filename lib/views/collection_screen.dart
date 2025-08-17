import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/card_model.dart' as models;
import '../viewmodels/game_providers.dart';

class CollectionScreen extends ConsumerWidget {
  const CollectionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final collectedCards = ref.watch(collectionProvider);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF1E3A8A),
              const Color(0xFF3B82F6).withValues(alpha: 0.8),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Header
                Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      'Koleksiyonum',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              // Statistics
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.2),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatCard(
                      'Hayvan Kartları',
                      '${collectedCards.where((card) => card.theme == models.CardTheme.animals).length}',
                      Icons.pets,
                      const Color(0xFF10B981),
                    ),
                    _buildStatCard(
                      'Meyve Kartları',
                      '${collectedCards.where((card) => card.theme == models.CardTheme.fruits).length}',
                      Icons.apple,
                      const Color(0xFFF59E0B),
                    ),
                    _buildStatCard(
                      'Ülke Kartları',
                      '${collectedCards.where((card) => card.theme == models.CardTheme.countries).length}',
                      Icons.flag,
                      const Color(0xFFEF4444),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Collection Tabs
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.6, // Ekranın %60'ı
                child: DefaultTabController(
                  length: 4,
                  child: Column(
                    children: [
                      TabBar(
                        indicatorColor: Colors.white,
                        labelColor: Colors.white,
                        unselectedLabelColor: Colors.white.withValues(alpha: 0.6),
                        tabs: const [
                          Tab(text: 'Hayvanlar'),
                          Tab(text: 'Meyveler'),
                          Tab(text: 'Ülkeler'),
                          Tab(text: 'Renkler'),
                        ],
                      ),
                      Expanded(
                        child: TabBarView(
                          children: [
                            _buildThemeCollection(
                              context,
                              ref,
                              models.CardTheme.animals,
                              collectedCards,
                            ),
                            _buildThemeCollection(
                              context,
                              ref,
                              models.CardTheme.fruits,
                              collectedCards,
                            ),
                            _buildThemeCollection(
                              context,
                              ref,
                              models.CardTheme.countries,
                              collectedCards,
                            ),
                            _buildThemeCollection(
                              context,
                              ref,
                              models.CardTheme.colors,
                              collectedCards,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Column(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(25),
          ),
          child: Icon(
            icon,
            color: Colors.white,
            size: 24,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          title,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.8),
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildThemeCollection(
    BuildContext context,
    WidgetRef ref,
    models.CardTheme theme,
    List<models.CardModel> collectedCards,
  ) {
    final themeCards = collectedCards.where((card) => card.theme == theme).toList();

    if (themeCards.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.collections_outlined,
              size: 80,
              color: Colors.white.withValues(alpha: 0.3),
            ),
            const SizedBox(height: 16),
            Text(
              'Henüz ${_getThemeName(theme).toLowerCase()} kartın yok',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.7),
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Oyun oynayarak kart topla!',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.5),
                fontSize: 14,
              ),
            ),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      padding: EdgeInsets.all(MediaQuery.of(context).size.width * 0.04), // Ekranın %4'ü
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: MediaQuery.of(context).size.width * 0.03, // Ekranın %3'ü
          mainAxisSpacing: MediaQuery.of(context).size.width * 0.03, // Ekranın %3'ü
          childAspectRatio: 1.5, // Daha geniş kartlar - text için daha fazla alan
        ),
        itemCount: themeCards.length,
        itemBuilder: (context, index) {
          final card = themeCards[index];
          return _buildCollectionCard(context, card);
        },
      ),
    );
  }

  Widget _buildCollectionCard(BuildContext context, models.CardModel card) {
    final screenWidth = MediaQuery.of(context).size.width;
    
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.2),
        ),
      ),
      child: Container(
        margin: EdgeInsets.all(screenWidth * 0.02), // Ekranın %2'si
        decoration: BoxDecoration(
          color: _getThemeColor(card.theme).withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            card.imagePath, // imagePath emoji içeriyor
            style: TextStyle(
              fontSize: screenWidth * 0.1, // Emoji boyutunu daha da büyüttük
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  Color _getThemeColor(models.CardTheme theme) {
    switch (theme) {
      case models.CardTheme.animals:
        return const Color(0xFF10B981);
      case models.CardTheme.fruits:
        return const Color(0xFFF59E0B);
      case models.CardTheme.countries:
        return const Color(0xFFEF4444);
      case models.CardTheme.colors:
        return const Color(0xFF8B5CF6);
    }
  }

  String _getThemeName(models.CardTheme theme) {
    switch (theme) {
      case models.CardTheme.animals:
        return 'Hayvan';
      case models.CardTheme.fruits:
        return 'Meyve';
      case models.CardTheme.countries:
        return 'Ülke';
      case models.CardTheme.colors:
        return 'Renk';
    }
  }
}
