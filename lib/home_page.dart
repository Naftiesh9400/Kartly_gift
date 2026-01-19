import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'all_brands_page.dart';
import 'all_categories_page.dart';
import 'cart_page.dart';
import 'cart_service.dart';
import 'gift_page.dart';
import 'profile_page.dart';
import 'product_details_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Column(
          children: [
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
            const Expanded(child: HomeContent()),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (index) {
          if (index == 1) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const GiftPage()),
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
}

class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  String _searchQuery = '';
  late Timer _timer;
  Duration _timeLeft = const Duration(hours: 12, minutes: 45, seconds: 0);
  late PageController _giftCardPageController;
  late Timer _giftCardTimer;
  int _currentGiftCardPage = 0;
  late PageController _saleBannerPageController;
  late Timer _saleBannerTimer;
  int _currentSaleBannerPage = 0;

  @override
  void initState() {
    super.initState();
    _startTimer();
    _giftCardPageController = PageController();
    _startGiftCardTimer();
    _saleBannerPageController = PageController();
    _startSaleBannerTimer();
  }

  @override
  void dispose() {
    _timer.cancel();
    _giftCardTimer.cancel();
    _giftCardPageController.dispose();
    _saleBannerTimer.cancel();
    _saleBannerPageController.dispose();
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          if (_timeLeft.inSeconds > 0) {
            _timeLeft = _timeLeft - const Duration(seconds: 1);
          } else {
            _timer.cancel();
          }
        });
      }
    });
  }

  void _startGiftCardTimer() {
    _giftCardTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (mounted) {
        int nextPage = _currentGiftCardPage + 1;
        if (nextPage >= 3) {
          nextPage = 0;
        }
        if (_giftCardPageController.hasClients) {
          _giftCardPageController.animateToPage(
            nextPage,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        }
      }
    });
  }

  void _startSaleBannerTimer() {
    _saleBannerTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (mounted) {
        int nextPage = _currentSaleBannerPage + 1;
        if (nextPage >= 3) {
          nextPage = 0;
        }
        if (_saleBannerPageController.hasClients) {
          _saleBannerPageController.animateToPage(
            nextPage,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        }
      }
    });
  }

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

  @override
  Widget build(BuildContext context) {
    final filteredTopBrands = _topBrands
        .where(
          (brand) => (brand['name'] as String).toLowerCase().contains(
            _searchQuery.toLowerCase(),
          ),
        )
        .toList();
    final filteredPopularBrands = _popularBrands
        .where(
          (brand) => (brand['name'] as String).toLowerCase().contains(
            _searchQuery.toLowerCase(),
          ),
        )
        .toList();
    final filteredExclusiveOffers = _exclusiveOffers
        .where(
          (brand) => (brand['name'] as String).toLowerCase().contains(
            _searchQuery.toLowerCase(),
          ),
        )
        .toList();

    return RefreshIndicator(
      onRefresh: () async {
        // Simulate a network refresh delay
        await Future.delayed(const Duration(seconds: 2));
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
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
                    hintText: 'Search for brands & categories',
                    hintStyle: TextStyle(color: Colors.grey[600]),
                    prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                  ),
                ),
              ),
            ),

            // Sale Banner
            _buildSaleBanner(),

            const SizedBox(height: 20),

            // Categories Section
            _buildCategorySection(),

            const SizedBox(height: 20),

            // Top Brands Section
            _buildTopBrandsSection(filteredTopBrands),

            const SizedBox(height: 30),

            // Popular Brands Section
            _buildPopularBrandsSection(filteredPopularBrands),

            const SizedBox(height: 30),

            // Gift Card Section
            _buildGiftCardSection(),

            const SizedBox(height: 30),

            // Exclusive Offers Section
            _buildExclusiveOffersSection(filteredExclusiveOffers),

            _buildFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 40),
        // Text line
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Made with ',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
            const Icon(Icons.favorite, size: 20, color: Colors.red),
            Text(
              ' in India',
              style: TextStyle(
                fontSize: 24,
                color: Colors.grey[600],
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        SvgPicture.asset(
          "assets/images/Group 22405.svg",
          width: MediaQuery.of(context).size.width,
          fit: BoxFit.fitWidth,
        ),
        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildSaleBanner() {
    return SizedBox(
      height: 180,
      child: PageView(
        controller: _saleBannerPageController,
        onPageChanged: (index) {
          setState(() {
            _currentSaleBannerPage = index;
          });
        },
        children: [
          _buildImageBanner(
            'https://img.freepik.com/premium-vector/happy-valentine-s-day-banner-with-cute-heart-desserts-chocolate-bar-gift-box_116796-327.jpg',
          ),
          _buildImageBanner(
            'https://t4.ftcdn.net/jpg/03/13/56/27/360_F_313562793_8zHfvDYq56haQAvRw3I7gDnTbeSeDEwC.jpg',
          ),
          _buildImageBanner(
            'https://i.pinimg.com/736x/5d/f0/19/5df019231e425e70e0b3a9bab97c0648.jpg',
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

  Widget _buildCategorySection() {
    final categories = [
      {'icon': Icons.games, 'name': 'Gaming', 'color': Colors.purple},
      {'icon': Icons.fastfood, 'name': 'Food', 'color': Colors.orange},
      {'icon': Icons.shopping_bag, 'name': 'Shopping', 'color': Colors.blue},
      {'icon': Icons.movie, 'name': 'Movies', 'color': Colors.red},
      {'icon': Icons.flight, 'name': 'Travel', 'color': Colors.green},
      {'icon': Icons.music_note, 'name': 'Music', 'color': Colors.pink},
      {'icon': Icons.fitness_center, 'name': 'Sports', 'color': Colors.teal},
      {'icon': Icons.spa, 'name': 'Beauty', 'color': Colors.cyan},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Categories',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AllCategoriesPage(),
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
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            childAspectRatio: 0.8,
            crossAxisSpacing: 16,
            mainAxisSpacing: 4,
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                final categoryName = categories[index]['name'] as String;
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
                      color: (categories[index]['color'] as Color).withValues(
                        alpha: 0.1,
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      categories[index]['icon'] as IconData,
                      color: categories[index]['color'] as Color,
                      size: 28,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    categories[index]['name'] as String,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildTopBrandsSection(List<Map<String, dynamic>> brands) {
    if (brands.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Popular Gift Cards',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AllBrandsPage(
                        title: 'Popular Gift Cards',
                        brands: brands,
                      ),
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
          itemCount: brands.length > 4 ? 4 : brands.length,
          itemBuilder: (context, index) {
            final brand = brands[index];
            return _buildBrandCard(context, brand);
          },
        ),
      ],
    );
  }

  Widget _buildBrandCard(BuildContext context, Map<String, dynamic> product) {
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
            Positioned(
              top: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: const BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(8),
                    bottomRight: Radius.circular(8),
                  ),
                ),
                child: const Text(
                  '8% OFF',
                  style: TextStyle(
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

  Widget _buildPopularBrandsSection(List<Map<String, dynamic>> brands) {
    if (brands.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Best Seller Gift Cards',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AllBrandsPage(
                        title: 'Best Seller Gift Cards',
                        brands: brands,
                      ),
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
          itemCount: brands.length > 4 ? 4 : brands.length,
          itemBuilder: (context, index) {
            final brand = brands[index];
            return _buildBrandCard(context, brand);
          },
        ),
      ],
    );
  }

  Widget _buildGiftCardSection() {
    return SizedBox(
      height: 180,
      child: PageView(
        controller: _giftCardPageController,
        onPageChanged: (index) {
          setState(() {
            _currentGiftCardPage = index;
          });
        },
        children: [
          _buildGiftCardItem(
            colors: [Colors.purple[800]!, Colors.purple[600]!],
            title: 'FLAT',
            discount: '20% OFF',
            subtitle: 'over & above brand offers',
            buttonText: 'Buy Gift Card',
            buttonColor: Colors.purple,
          ),
          _buildGiftCardItem(
            colors: [Colors.blue[800]!, Colors.blue[600]!],
            title: 'SPECIAL',
            discount: '10% BACK',
            subtitle: 'on your first purchase',
            buttonText: 'Claim Now',
            buttonColor: Colors.blue,
          ),
          _buildGiftCardItem(
            colors: [Colors.orange[800]!, Colors.orange[600]!],
            title: 'MEGA',
            discount: '15% OFF',
            subtitle: 'on all electronics',
            buttonText: 'Shop Now',
            buttonColor: Colors.orange,
          ),
        ],
      ),
    );
  }

  Widget _buildGiftCardItem({
    required List<Color> colors,
    required String title,
    required String discount,
    required String subtitle,
    required String buttonText,
    required Color buttonColor,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  discount,
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: buttonColor,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              buttonText,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExclusiveOffersSection(List<Map<String, dynamic>> offers) {
    if (offers.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Exclusive Offers',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              _buildCountdownTimer(),
            ],
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.9,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: offers.length,
            itemBuilder: (context, index) {
              final offer = offers[index];
              return _buildExclusiveOfferCard(context, offer);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCountdownTimer() {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(_timeLeft.inHours);
    final minutes = twoDigits(_timeLeft.inMinutes.remainder(60));
    final seconds = twoDigits(_timeLeft.inSeconds.remainder(60));

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.red[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.red[100]!),
      ),
      child: Row(
        children: [
          const Icon(Icons.timer_outlined, size: 16, color: Colors.red),
          const SizedBox(width: 12),
          Text(
            'Ends in $hours:$minutes:$seconds',
            style: const TextStyle(
              color: Colors.red,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExclusiveOfferCard(
    BuildContext context,
    Map<String, dynamic> product,
  ) {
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
            Positioned(
              top: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: const BoxDecoration(
                  color: Colors.red,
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
