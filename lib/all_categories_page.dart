import 'package:flutter/material.dart';
import 'all_brands_page.dart';

class AllCategoriesPage extends StatefulWidget {
  const AllCategoriesPage({super.key});

  @override
  State<AllCategoriesPage> createState() => _AllCategoriesPageState();
}

class _AllCategoriesPageState extends State<AllCategoriesPage> {
  final List<Map<String, dynamic>> _categories = [
    {'icon': Icons.games, 'name': 'Gaming', 'color': Colors.purple},
    {'icon': Icons.fastfood, 'name': 'Food', 'color': Colors.orange},
    {'icon': Icons.shopping_bag, 'name': 'Shopping', 'color': Colors.blue},
    {'icon': Icons.movie, 'name': 'Movies', 'color': Colors.red},
    {'icon': Icons.flight, 'name': 'Travel', 'color': Colors.green},
    {'icon': Icons.music_note, 'name': 'Music', 'color': Colors.pink},
    {'icon': Icons.fitness_center, 'name': 'Sports', 'color': Colors.teal},
    {'icon': Icons.spa, 'name': 'Beauty', 'color': Colors.cyan},
    {'icon': Icons.book, 'name': 'Books', 'color': Colors.brown},
    {'icon': Icons.pets, 'name': 'Pets', 'color': Colors.amber},
    {'icon': Icons.home, 'name': 'Home', 'color': Colors.indigo},
    {'icon': Icons.computer, 'name': 'Tech', 'color': Colors.grey},
    {'icon': Icons.school, 'name': 'Education', 'color': Colors.deepOrange},
    {
      'icon': Icons.local_florist,
      'name': 'Flowers',
      'color': Colors.pinkAccent,
    },
    {'icon': Icons.directions_car, 'name': 'Auto', 'color': Colors.blueGrey},
    {'icon': Icons.child_care, 'name': 'Kids', 'color': Colors.lightBlue},
  ];

  // Dynamic data for Top Brands
  final List<Map<String, dynamic>> _topBrands = const [
    {
      'name': 'STEAM',
      'category': 'Gaming',
      'color': Color(0xFF0D47A1),
      'icon': Icons.games,
      'description':
          'The ultimate entertainment platform. Play, connect, create, and more.',
      'howToUse':
          '1. Log in to your Steam account.\n2. Go to "Redeem a Steam Wallet Code".\n3. Enter the code and click Continue.',
      'denominations': [10, 20, 50, 100],
    },
    {
      'name': 'MYKA',
      'category': 'Shopping',
      'color': Colors.purple,
      'icon': Icons.card_giftcard,
      'description': 'Fashion and lifestyle products for everyone.',
      'denominations': [25, 50, 100],
    },
    {
      'name': 'zomato',
      'category': 'Food',
      'color': Colors.red,
      'icon': Icons.restaurant,
      'description': 'Discover the best food & drinks in your city.',
      'denominations': [15, 25, 50],
    },
    {
      'name': 'Flipkart',
      'category': 'Shopping',
      'color': Colors.blue,
      'icon': Icons.shopping_bag,
      'description': 'The one-stop shopping destination.',
      'denominations': [50, 100, 500],
    },
    {
      'name': 'Amazon',
      'category': 'Shopping',
      'color': Colors.orange,
      'icon': Icons.shopping_cart,
      'description': 'Shop for anything on Amazon. The perfect gift.',
      'denominations': [10, 25, 50, 100],
    },
  ];

  // Dynamic data for Popular Brands
  final List<Map<String, dynamic>> _popularBrands = const [
    {
      'name': 'Uber',
      'category': 'Travel',
      'color': Colors.black,
      'icon': Icons.local_taxi,
      'description': 'Get a ride in minutes.',
      'denominations': [15, 25, 50],
    },
    {
      'name': 'Swiggy',
      'category': 'Food',
      'color': Colors.orange,
      'icon': Icons.fastfood,
      'description': 'Food delivery from top restaurants.',
      'denominations': [20, 50],
    },
    {
      'name': 'Nike',
      'category': 'Sports',
      'color': Colors.black,
      'icon': Icons.directions_run,
      'description': 'Just Do It. Sports shoes and apparel.',
      'denominations': [50, 100, 200],
    },
    {
      'name': 'Adidas',
      'category': 'Sports',
      'color': Colors.blueGrey,
      'icon': Icons.sports_soccer,
      'description': 'Impossible is Nothing.',
      'denominations': [50, 100, 200],
    },
    {
      'name': 'PlayStation',
      'category': 'Gaming',
      'color': Colors.blue,
      'icon': Icons.gamepad,
      'description': 'PlayStation Store Gift Cards.',
      'denominations': [10, 25, 50],
    },
    {
      'name': 'Xbox',
      'category': 'Gaming',
      'color': Colors.green,
      'icon': Icons.videogame_asset,
      'description': 'Xbox Gift Cards for games and entertainment.',
      'denominations': [15, 25, 50],
    },
    {
      'name': 'Spotify',
      'category': 'Music',
      'color': Colors.green,
      'icon': Icons.music_note,
      'description': 'Music for everyone.',
      'denominations': [10, 30, 60],
    },
    {
      'name': 'Sephora',
      'category': 'Beauty',
      'color': Colors.black,
      'icon': Icons.brush,
      'description': 'Discover the latest in beauty.',
      'denominations': [25, 50, 100],
    },
  ];

  // Dynamic data for Exclusive Offers
  final List<Map<String, dynamic>> _exclusiveOffers = const [
    {
      'name': 'Myntra',
      'category': 'Shopping',
      'color': Colors.pink,
      'icon': Icons.shopping_bag,
      'description': 'Fashion & Lifestyle',
      'denominations': [50, 100, 200],
      'discount': '12% OFF',
    },
    {
      'name': 'Dominos',
      'category': 'Food',
      'color': Color(0xFF006491),
      'icon': Icons.local_pizza,
      'description': 'Pizza delivery',
      'denominations': [20, 50],
      'discount': '15% OFF',
    },
    {
      'name': 'KFC',
      'category': 'Food',
      'color': Colors.red,
      'icon': Icons.fastfood,
      'description': 'Finger Lickin Good',
      'denominations': [20, 50],
      'discount': '10% OFF',
    },
    {
      'name': 'BookMyShow',
      'category': 'Movies',
      'color': Color(0xFFE50914),
      'icon': Icons.movie,
      'description': 'Movie Tickets',
      'denominations': [20, 50],
      'discount': '5% OFF',
    },
  ];

  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredCategories = _categories
        .where(
          (category) => (category['name'] as String).toLowerCase().contains(
            _searchQuery.toLowerCase(),
          ),
        )
        .toList();

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('All Categories'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: TextField(
                controller: _searchController,
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value;
                  });
                },
                decoration: const InputDecoration(
                  hintText: 'Search categories...',
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: filteredCategories.isEmpty
                ? const Center(child: Text('No categories found'))
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4,
                          childAspectRatio: 0.8,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                        ),
                    itemCount: filteredCategories.length,
                    itemBuilder: (context, index) {
                      final category = filteredCategories[index];
                      return GestureDetector(
                        onTap: () {
                          final categoryName = category['name'] as String;
                          final allProducts = [
                            ..._topBrands,
                            ..._popularBrands,
                            ..._exclusiveOffers,
                          ];
                          final categoryProducts = allProducts
                              .where(
                                (product) =>
                                    product.containsKey('category') &&
                                    product['category'] == categoryName,
                              )
                              .toList();

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => AllBrandsPage(
                                title: categoryName,
                                brands: categoryProducts,
                              ),
                            ),
                          );
                        },
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: (category['color'] as Color).withValues(
                                  alpha: 0.1,
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                category['icon'] as IconData,
                                color: category['color'] as Color,
                                size: 28,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              category['name'] as String,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
