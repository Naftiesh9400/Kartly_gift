import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'all_brands_page.dart';
import 'cart_page.dart';
import 'cart_service.dart';
import 'home_page.dart';
import 'profile_page.dart';
import 'product_details_page.dart';

class GiftPage extends StatefulWidget {
  const GiftPage({super.key});

  @override
  State<GiftPage> createState() => _GiftPageState();
}

class _GiftPageState extends State<GiftPage> {
  String _searchQuery = '';
  late PageController _bannerPageController;
  late Timer _bannerTimer;
  int _currentBannerPage = 0;

  // Dynamic Data
  final List<Map<String, dynamic>> _anniversaryGifts = const [
    {
      'name': 'Tanishq',
      'category': 'Jewellery',
      'color': Colors.amber,
      'icon': Icons.diamond,
      'description': 'Elegant jewellery for your special one.',
      'denominations': [100, 200, 500],
      'discount': '5% OFF',
    },
    {
      'name': 'Titan',
      'category': 'Watches',
      'color': Colors.black,
      'icon': Icons.watch,
      'description': 'Timeless gifts for timeless moments.',
      'denominations': [50, 100, 200],
      'discount': '10% OFF',
    },
    {
      'name': 'Ferns N Petals',
      'category': 'Flowers',
      'color': Colors.green,
      'icon': Icons.local_florist,
      'description': 'Flowers and cakes for anniversary.',
      'denominations': [20, 50],
      'discount': '15% OFF',
    },
    {
      'name': 'Archies',
      'category': 'Gifts',
      'color': Colors.red,
      'icon': Icons.card_giftcard,
      'description': 'Express your love with Archies.',
      'denominations': [10, 25, 50],
      'discount': '8% OFF',
    },
  ];

  final List<Map<String, dynamic>> _birthdayGifts = const [
    {
      'name': 'Hamleys',
      'category': 'Toys',
      'color': Colors.redAccent,
      'icon': Icons.toys,
      'description': 'The finest toys in the world.',
      'denominations': [25, 50, 100],
      'discount': '10% OFF',
    },
    {
      'name': 'Baskin Robbins',
      'category': 'Food',
      'color': Colors.pink,
      'icon': Icons.icecream,
      'description': '31 Flavors of happiness.',
      'denominations': [10, 20],
      'discount': '5% OFF',
    },
    {
      'name': 'Dominos',
      'category': 'Food',
      'color': Colors.blue,
      'icon': Icons.local_pizza,
      'description': 'Pizza party for birthday.',
      'denominations': [15, 30],
      'discount': '12% OFF',
    },
    {
      'name': 'Amazon',
      'category': 'Shopping',
      'color': Colors.orange,
      'icon': Icons.shopping_cart,
      'description': 'Gift whatever they want.',
      'denominations': [10, 50, 100],
      'discount': '2% OFF',
    },
  ];

  final List<Map<String, dynamic>> _weddingGifts = const [
    {
      'name': 'MakeMyTrip',
      'category': 'Travel',
      'color': Colors.red,
      'icon': Icons.flight,
      'description': 'Honeymoon packages and travel.',
      'denominations': [100, 500, 1000],
      'discount': '5% OFF',
    },
    {
      'name': 'Taj Hotels',
      'category': 'Travel',
      'color': Colors.brown,
      'icon': Icons.hotel,
      'description': 'Luxury stays and dining.',
      'denominations': [100, 200, 500],
      'discount': '8% OFF',
    },
    {
      'name': 'Home Centre',
      'category': 'Home',
      'color': Colors.teal,
      'icon': Icons.chair,
      'description': 'Furniture and home decor.',
      'denominations': [50, 100, 200],
      'discount': '10% OFF',
    },
    {
      'name': 'Kalyan',
      'category': 'Jewellery',
      'color': Colors.amber,
      'icon': Icons.diamond,
      'description': 'Precious jewellery for the couple.',
      'denominations': [100, 500],
      'discount': '3% OFF',
    },
  ];

  final List<Map<String, dynamic>> _festivalsGifts = const [
    {
      'name': 'Pantaloons',
      'category': 'Fashion',
      'color': Colors.orange,
      'icon': Icons.shopping_bag,
      'description': 'Festive wear for everyone.',
      'denominations': [100, 500, 1000],
      'discount': '10% OFF',
    },
    {
      'name': 'Cadbury',
      'category': 'Food',
      'color': Colors.purple,
      'icon': Icons.cake,
      'description': 'Sweet celebrations.',
      'denominations': [50, 100],
      'discount': '5% OFF',
    },
  ];

  final List<Map<String, dynamic>> _congratsGifts = const [
    {
      'name': 'Starbucks',
      'category': 'Food',
      'color': Colors.green,
      'icon': Icons.coffee,
      'description': 'Treat them to a coffee.',
      'denominations': [10, 20, 50],
      'discount': '5% OFF',
    },
    {
      'name': 'H&M',
      'category': 'Fashion',
      'color': Colors.red,
      'icon': Icons.checkroom,
      'description': 'New job, new wardrobe.',
      'denominations': [50, 100],
      'discount': '8% OFF',
    },
  ];

  final List<Map<String, dynamic>> _thankYouGifts = const [
    {
      'name': 'Crossword',
      'category': 'Books',
      'color': Colors.yellow,
      'icon': Icons.book,
      'description': 'For the book lovers.',
      'denominations': [20, 50],
      'discount': '10% OFF',
    },
    {
      'name': 'The Body Shop',
      'category': 'Beauty',
      'color': Colors.greenAccent,
      'icon': Icons.spa,
      'description': 'Self-care thank you gift.',
      'denominations': [25, 50],
      'discount': '15% OFF',
    },
  ];

  @override
  void initState() {
    super.initState();
    _bannerPageController = PageController();
    _startBannerTimer();
  }

  @override
  void dispose() {
    _bannerTimer.cancel();
    _bannerPageController.dispose();
    super.dispose();
  }

  void _startBannerTimer() {
    _bannerTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (mounted) {
        int nextPage = _currentBannerPage + 1;
        if (nextPage >= 3) {
          nextPage = 0;
        }
        if (_bannerPageController.hasClients) {
          _bannerPageController.animateToPage(
            nextPage,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        }
      }
    });
  }

  List<Map<String, dynamic>> _getGiftsForOccasion(String occasion) {
    switch (occasion) {
      case 'Birthday':
        return _birthdayGifts;
      case 'Anniversary':
        return _anniversaryGifts;
      case 'Wedding':
        return _weddingGifts;
      case 'Festivals':
        return _festivalsGifts;
      case 'Congrats':
        return _congratsGifts;
      case 'Thank You':
        return _thankYouGifts;
      default:
        return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: Row(
                children: [
                  SvgPicture.asset(
                    "assets/images/logo.svg",
                    height: 50,
                    width: 50,
                  ),
                  const Spacer(),
                  ListenableBuilder(
                    listenable: CartService(),
                    builder: (context, child) {
                      final itemCount = CartService().items.length;
                      return Stack(
                        alignment: Alignment.topRight,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.shopping_cart),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const CartPage(),
                                ),
                              );
                            },
                          ),
                          if (itemCount > 0)
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                              constraints: const BoxConstraints(
                                minWidth: 16,
                                minHeight: 16,
                              ),
                              child: Text(
                                '$itemCount',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Search Bar
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 5,
                      ),
                      child: Container(
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          onChanged: (value) {
                            setState(() => _searchQuery = value);
                          },
                          decoration: InputDecoration(
                            hintText: 'Search for gifts...',
                            hintStyle: TextStyle(color: Colors.grey[600]),
                            prefixIcon: Icon(
                              Icons.search,
                              color: Colors.grey[600],
                            ),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Banner
                    _buildBanner(),

                    const SizedBox(height: 20),

                    // Occasions
                    _buildOccasionsSection(),

                    const SizedBox(height: 20),

                    // Anniversary Section
                    _buildGiftSection('Anniversary Gifts', _anniversaryGifts),

                    const SizedBox(height: 20),

                    // Birthday Section
                    _buildGiftSection('Birthday Gifts', _birthdayGifts),

                    const SizedBox(height: 20),

                    // Wedding Section
                    _buildGiftSection('Wedding Gifts', _weddingGifts),

                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const HomePage()),
            );
          } else if (index == 2) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const ProfilePage()),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.card_giftcard_outlined),
            activeIcon: Icon(Icons.card_giftcard),
            label: 'Gift',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildBanner() {
    return SizedBox(
      height: 180,
      child: PageView(
        controller: _bannerPageController,
        onPageChanged: (index) {
          setState(() {
            _currentBannerPage = index;
          });
        },
        children: [
          _buildImageBanner(
            'https://img.freepik.com/free-vector/realistic-gift-card-template_23-2149156662.jpg',
          ),
          _buildImageBanner(
            'https://img.freepik.com/free-vector/flat-design-gift-card-template_23-2149160067.jpg',
          ),
          _buildImageBanner(
            'https://img.freepik.com/free-vector/gradient-gift-card-template_23-2149156661.jpg',
          ),
        ],
      ),
    );
  }

  Widget _buildImageBanner(String imageUrl) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(
          image: NetworkImage(imageUrl),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildOccasionsSection() {
    final occasions = [
      {'icon': Icons.cake, 'name': 'Birthday', 'color': Colors.pink},
      {'icon': Icons.favorite, 'name': 'Anniversary', 'color': Colors.red},
      {'icon': Icons.people, 'name': 'Wedding', 'color': Colors.purple},
      {'icon': Icons.star, 'name': 'Festivals', 'color': Colors.orange},
      {'icon': Icons.thumb_up, 'name': 'Congrats', 'color': Colors.blue},
      {'icon': Icons.card_giftcard, 'name': 'Thank You', 'color': Colors.teal},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Shop by Occasion',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 100,
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: occasions.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  final occasionName = occasions[index]['name'] as String;
                  final gifts = _getGiftsForOccasion(occasionName);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AllBrandsPage(
                        title: '$occasionName Gifts',
                        brands: gifts,
                      ),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: (occasions[index]['color'] as Color)
                              .withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          occasions[index]['icon'] as IconData,
                          color: occasions[index]['color'] as Color,
                          size: 28,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        occasions[index]['name'] as String,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildGiftSection(String title, List<Map<String, dynamic>> gifts) {
    final filteredGifts = gifts
        .where(
          (gift) => (gift['name'] as String).toLowerCase().contains(
            _searchQuery.toLowerCase(),
          ),
        )
        .toList();

    if (filteredGifts.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          AllBrandsPage(title: title, brands: gifts),
                    ),
                  );
                },
                child: const Text('View All'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        GridView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.9,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: filteredGifts.length > 4 ? 4 : filteredGifts.length,
          itemBuilder: (context, index) {
            final gift = filteredGifts[index];
            return _buildGiftCard(context, gift);
          },
        ),
      ],
    );
  }

  Widget _buildGiftCard(BuildContext context, Map<String, dynamic> product) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailsPage(product: product),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.1),
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: (product['color'] as Color).withValues(alpha: 0.1),
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(12),
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        product['icon'] as IconData,
                        size: 40,
                        color: product['color'] as Color,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    children: [
                      Text(
                        product['name'] as String,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        product['description'] as String,
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (product.containsKey('discount'))
              Positioned(
                top: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: const BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(8),
                      bottomRight: Radius.circular(8),
                    ),
                  ),
                  child: Text(
                    product['discount'] as String,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
