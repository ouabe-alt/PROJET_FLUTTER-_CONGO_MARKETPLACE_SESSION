import 'package:flutter/material.dart';
import '../core/app_state.dart';
import 'home_screen.dart';

class CategoriesScreen extends StatelessWidget {
  final AppState appState;
  
  const CategoriesScreen({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Catégories',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.85,
        ),
        itemCount: 8,
        itemBuilder: (context, index) {
          final categories = [
            {'name': 'Légumes', 'icon': Icons.eco, 'color': Colors.green},
            {'name': 'Fruits', 'icon': Icons.apple, 'color': Colors.red},
            {'name': 'Poissons', 'icon': Icons.set_meal, 'color': Colors.blue},
            {'name': 'Viandes', 'icon': Icons.restaurant, 'color': Colors.brown},
            {'name': 'Céréales', 'icon': Icons.grass, 'color': Colors.amber},
            {'name': 'Épices', 'icon': Icons.local_fire_department, 'color': Colors.orange},
            {'name': 'Boissons', 'icon': Icons.local_drink, 'color': Colors.cyan},
            {'name': 'Artisanat', 'icon': Icons.brush, 'color': Colors.purple},
          ];
          
          final category = categories[index];
          
          return GestureDetector(
            onTap: () {
              // Navigate to home with category filter
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => HomeScreen(
                    appState: appState,
                    initialCategory: category['name'] as String,
                  ),
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: (category['color'] as Color).withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      category['icon'] as IconData,
                      size: 48,
                      color: category['color'] as Color,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    category['name'] as String,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
