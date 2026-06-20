import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'shop_screen.dart';
import '../services/backend_monitor.dart';

class CategoryListScreen extends StatelessWidget {
  final String title;
  final List<Map<String, dynamic>> categories;

  const CategoryListScreen({
    super.key,
    required this.title,
    required this.categories,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Categories', style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.search, color: Colors.black), onPressed: () {}),
        ],
      ),
      body: BackendAwareBody(
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CatalogScreen(category: title),
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primary,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                elevation: 0,
              ),
              child: const Text('VIEW ALL ITEMS',
                  style: TextStyle(
                      fontWeight: FontWeight.w700, letterSpacing: 1.2)),
            ),
          ),
          const SizedBox(height: 16),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text('Choose category',
                style: TextStyle(
                    color: AppTheme.greyText,
                    fontSize: 13,
                    fontWeight: FontWeight.w500)),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: categories.length,
              itemBuilder: (context, i) {
                final cat = categories[i];
                final catName = cat['category_name'] ?? cat.toString();
                return ListTile(
                  title: Text(catName,
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w400)),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: AppTheme.greyText),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CatalogScreen(category: catName),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      ),
    );
  }
}
