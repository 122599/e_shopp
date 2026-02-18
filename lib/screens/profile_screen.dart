import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import '../providers/theme_provider.dart';
import '../providers/item_provider.dart';
import '../models/item_model.dart';
import 'product_detail_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final itemProvider = Provider.of<ItemProvider>(context);
    final user = userProvider.getUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon: Icon(
              themeProvider.darkTheme ? Icons.light_mode : Icons.dark_mode,
            ),
            onPressed: () {
              themeProvider.toggleTheme();
            },
            tooltip: 'Toggle theme',
          ),
        ],
      ),
      body: user == null
          ? const Center(child: Text('Please log in'))
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome ${user.username}',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    user.email,
                    style: TextStyle(
                      fontSize: 16,
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withOpacity(0.6),
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Orders and Recently Viewed Cards
                  Row(
                    children: [
                      Expanded(
                        child: Card(
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ListTile(
                            leading: Icon(
                              Icons.shopping_bag,
                              color: Colors.blue[800],
                            ),
                            title: const Text('Orders'),
                            subtitle: const Text('View your past orders'),
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (ctx) => AlertDialog(
                                  title: const Text('Orders'),
                                  content: const Text('No orders yet.'),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(ctx),
                                      child: const Text('OK'),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Card(
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ListTile(
                            leading: Icon(
                              Icons.history,
                              color: Colors.blue[800],
                            ),
                            title: const Text('Recently Viewed'),
                            subtitle: const Text(
                              'Products you recently viewed',
                            ),
                            onTap: () {
                              _showRecentlyViewedDialog(
                                context,
                                userProvider,
                                itemProvider,
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  // Logout Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.all(12.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        backgroundColor: Colors.blue[800],
                        foregroundColor: Colors.white,
                      ),
                      icon: const Icon(Icons.logout),
                      label: const Text("Logout"),
                      onPressed: () async {
                        await userProvider.logout();
                        Navigator.of(context).pushReplacementNamed('/');
                      },
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  void _showRecentlyViewedDialog(
    BuildContext context,
    UserProvider userProvider,
    ItemProvider itemProvider,
  ) {
    final recentlyViewedIds = userProvider.getUser?.userRecentlyViewed ?? [];

    if (recentlyViewedIds.isEmpty) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Recently Viewed'),
          content: const Text('No recently viewed products.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      return;
    }

    // Get the recently viewed items from itemProvider
    final allItems = itemProvider.items;
    final recentlyViewedItems = allItems
        .where((item) => recentlyViewedIds.contains(item.id))
        .toList();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Recently Viewed'),
        content: SizedBox(
          width: double.maxFinite,
          height: 300,
          child: recentlyViewedItems.isEmpty
              ? const Center(child: Text('No recently viewed products.'))
              : ListView.builder(
                  shrinkWrap: true,
                  itemCount: recentlyViewedItems.length,
                  itemBuilder: (context, index) {
                    final item = recentlyViewedItems[index];
                    return ListTile(
                      leading: item.imageUrl.isNotEmpty
                          ? Image.network(
                              item.imageUrl,
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) =>
                                  const Icon(Icons.image),
                            )
                          : const Icon(Icons.image),
                      title: Text(item.title),
                      subtitle: Text('KES ${item.price.toStringAsFixed(2)}'),
                      onTap: () {
                        Navigator.pop(ctx);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ProductDetailScreen(item: item),
                          ),
                        );
                      },
                    );
                  },
                ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
