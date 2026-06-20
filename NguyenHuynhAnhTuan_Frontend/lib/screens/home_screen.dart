import 'dart:async';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';
import '../state/app_state.dart';
import '../services/product_service.dart';
import '../services/backend_monitor.dart';
import '../widgets/common_widgets.dart';
import 'shop_screen.dart';
import 'visual_search_screen.dart';
import 'product_detail_screen.dart';
import 'main_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _pageController = PageController();
  int _currentPage = 0;

  List<Product> _newProducts  = [];
  List<Product> _saleProducts = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadProducts();
    BackendMonitor.isOnline.addListener(_onBackendStatusChanged);
  }

  void _onBackendStatusChanged() {
    if (BackendMonitor.isOnline.value && _newProducts.isEmpty && _saleProducts.isEmpty) {
      _loadProducts();
    }
  }

  Future<void> _loadProducts() async {
    try {
      final results = await Future.wait([
        ProductService.fetchNewProducts(),
        ProductService.fetchSaleProducts(),
      ]);
      setState(() {
        _newProducts  = results[0];
        _saleProducts = results[1];
        _isLoading    = false;
      });
    } catch (e) {
      setState(() {
        _error     = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    BackendMonitor.isOnline.removeListener(_onBackendStatusChanged);
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) => setState(() => _currentPage = index);

  Future<void> _refreshProducts() async {
    try {
      final results = await Future.wait([
        ProductService.fetchNewProducts(),
        ProductService.fetchSaleProducts(),
      ]);
      setState(() {
        _newProducts  = results[0];
        _saleProducts = results[1];
      });
    } catch (e) {
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: Colors.white,
        body: Center(child: CircularProgressIndicator()),
      );
    }
    if (_error != null) {
      return Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.wifi_off, size: 48, color: Colors.grey),
              const SizedBox(height: 12),
              Text('KhÃ´ng táº£i Ä‘Æ°á»£c dá»¯ liá»‡u', style: TextStyle(color: Colors.grey[600])),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  setState(() { _isLoading = true; _error = null; });
                  _loadProducts();
                },
                style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primary),
                child: const Text('Thá»­ láº¡i', style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
          children: [
            PageView(
              controller: _pageController,
              onPageChanged: _onPageChanged,
              children: [
                _Page1(
                  newProducts: _newProducts,
                  saleProducts: _saleProducts,
                ),
                _Page2(
                  newProducts: _newProducts,
                  saleProducts: _saleProducts,
                ),
                const _Page3(),
              ],
            ),


            Positioned(
              bottom: 12,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (i) {
                  final active = i == _currentPage;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: active ? 20 : 7,
                    height: 7,
                    decoration: BoxDecoration(
                      color: active ? AppTheme.primary : Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  );
                }),
              ),
            ),

            SafeArea(
              child: Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.only(top: 8, right: 8),
                  child: FloatingActionButton.small(
                    heroTag: 'vsearch',
                    onPressed: () => Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const VisualSearchScreen())),
                    backgroundColor: Colors.white.withValues(alpha:0.9),
                    elevation: 2,
                    child: const Icon(Icons.camera_alt_outlined,
                        color: AppTheme.black, size: 20),
                  ),
                ),
              ),
            ),
          ],
      ),
    );
  }
}

class _Page1 extends StatefulWidget {
  final List<Product> newProducts;
  final List<Product> saleProducts;
  const _Page1({required this.newProducts, required this.saleProducts});

  @override
  State<_Page1> createState() => _Page1State();
}

class _Page1State extends State<_Page1> {
  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        await context.findAncestorStateOfType<_HomeScreenState>()
            ?._refreshProducts();
      },
      color: AppTheme.primary,
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          const SliverToBoxAdapter(child: _AutoSlideBanner()),
          const _SectionHeader(title: 'New', subtitle: "You've never seen it before!"),
          SliverToBoxAdapter(child: _NewProductList(products: widget.newProducts)),
          const _SectionHeader(title: 'Sale', subtitle: 'Super summer sale'),
          SliverToBoxAdapter(child: _SaleProductList(products: widget.saleProducts)),
          const SliverToBoxAdapter(child: SizedBox(height: 36)),
        ],
      ),
    );
  }
}

class _Page2 extends StatefulWidget {
  final List<Product> newProducts;
  final List<Product> saleProducts;
  const _Page2({required this.newProducts, required this.saleProducts});

  @override
  State<_Page2> createState() => _Page2State();
}

class _Page2State extends State<_Page2> {
  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        await context.findAncestorStateOfType<_HomeScreenState>()
            ?._refreshProducts();
      },
      color: AppTheme.primary,
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: Stack(
              children: [
                CachedNetworkImage(imageUrl: 'https://images.unsplash.com/photo-1509631179647-0177331693ae?w=800',
                  height: 340,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorWidget: (context, url, error) =>
                      Container(height: 340, color: AppTheme.grey),
                ),
                Container(
                  height: 340,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Colors.black.withValues(alpha:0.55)],
                    ),
                  ),
                ),
                const Positioned(
                  bottom: 24,
                  left: 20,
                  child: Text('Street clothes',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.w800)),
                ),
              ],
            ),
          ),
          const _SectionHeader(title: 'Sale', subtitle: 'Super summer sale'),
          SliverToBoxAdapter(child: _SaleProductList(products: widget.saleProducts)),
          const _SectionHeader(title: 'New', subtitle: "You've never seen it before!"),
          SliverToBoxAdapter(child: _NewProductList(products: widget.newProducts)),
          const SliverToBoxAdapter(child: SizedBox(height: 36)),
        ],
      ),
    );
  }
}

class _Page3 extends StatelessWidget {
  const _Page3();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final w = constraints.maxWidth;
            return Column(
              children: [
                _CategoryTile(
                  imageUrl: 'https://images.unsplash.com/photo-1529139574466-a303027c1d8b?w=800',
                  label: 'New collection',
                  labelStyle: const TextStyle(color: Colors.white, fontSize: 34, fontWeight: FontWeight.w900),
                  height: w * 0.88,
                  alignment: Alignment.bottomRight,
                  padding: const EdgeInsets.only(right: 18, bottom: 20),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          Container(
                            width: double.infinity,
                            height: w * 0.5,
                            color: Colors.white,
                            padding: const EdgeInsets.all(16),
                            alignment: Alignment.centerLeft,
                            child: const Text('Summer\nsale',
                                style: TextStyle(
                                    color: AppTheme.primary,
                                    fontSize: 34,
                                    fontWeight: FontWeight.w900,
                                    height: 1.15)),
                          ),
                          _CategoryTile(
                            imageUrl: 'https://images.unsplash.com/photo-1509631179647-0177331693ae?w=800',
                            label: 'Black',
                            height: w * 0.5,
                            labelStyle: const TextStyle(color: Colors.white, fontSize: 34, fontWeight: FontWeight.w900),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: _CategoryTile(
                        imageUrl: 'assets/images/mens_hoodie.png',
                        label: "Men's\nhoodies",
                        height: w,
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 16),
                        labelStyle: const TextStyle(color: Colors.white, fontSize: 34, fontWeight: FontWeight.w900, height: 1.15),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 36),
              ],
            );
          },
        ),
      ),
    );
  }
}


class _SectionHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  const _SectionHeader({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                Text(subtitle,
                    style: const TextStyle(color: AppTheme.greyText, fontSize: 12)),
              ],
            ),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CatalogScreen(category: title),
                  ),
                );
              },
              child: const Text('View all', style: TextStyle(color: AppTheme.greyText)),
            ),
          ],
        ),
      ),
    );
  }
}

class _NewProductList extends StatelessWidget {
  final List<Product> products;
  const _NewProductList({required this.products});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: BackendMonitor.isOnline,
      builder: (context, isOnline, child) {
        if (!isOnline || products.isEmpty) {
          return const SizedBox(
            height: 280,
            child: Center(
              child: Text('Lost connection to the server.',
                  style: TextStyle(color: AppTheme.greyText)),
            ),
          );
        }
        return SizedBox(
          height: 280,
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: products.length,
            itemBuilder: (context, i) {
              return Container(
                width: 160,
                margin: const EdgeInsets.only(right: 12, top: 8, bottom: 8),
                child: ProductCard(product: products[i], isGrid: true, imageHeight: 200),
              );
            },
          ),
        );
      },
    );
  }
}

class _SaleProductList extends StatelessWidget {
  final List<Product> products;
  const _SaleProductList({required this.products});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: BackendMonitor.isOnline,
      builder: (context, isOnline, child) {
        if (!isOnline || products.isEmpty) {
          return const SizedBox(
            height: 280,
            child: Center(
              child: Text('Lost connection to the server.',
                  style: TextStyle(color: AppTheme.greyText)),
            ),
          );
        }
        return SizedBox(
          height: 280,
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: products.length,
            itemBuilder: (context, i) {
              return Container(
                width: 170,
                margin: const EdgeInsets.only(right: 12, top: 8, bottom: 8),
                child: ProductCard(product: products[i], isGrid: true, imageHeight: 200),
              );
            },
          ),
        );
      },
    );
  }
}
class _CategoryTile extends StatelessWidget {
  final String imageUrl;
  final String label;
  final double height;
  final TextStyle labelStyle;
  final AlignmentGeometry alignment;
  final EdgeInsetsGeometry padding;

  const _CategoryTile({
    required this.imageUrl,
    required this.label,
    required this.height,
    required this.labelStyle,
    this.alignment = Alignment.bottomLeft,
    this.padding = const EdgeInsets.only(left: 16, bottom: 16),
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: Stack(
        fit: StackFit.expand,
        children: [
          imageUrl.startsWith('http')
              ? CachedNetworkImage(
                  imageUrl: imageUrl,
                  fit: BoxFit.cover,
                  errorWidget: (context, url, error) =>
                      Container(color: AppTheme.grey))
              : Image.asset(
                  imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      Container(color: AppTheme.grey),
                ),
          Positioned(
            left: 0, right: 0, bottom: 0,
            height: height * 0.55,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black.withValues(alpha:0.55)],
                ),
              ),
            ),
          ),
          Align(
            alignment: alignment,
            child: Padding(
              padding: padding,
              child: Text(label, style: labelStyle),
            ),
          ),
        ],
      ),
    );
  }
}

class _AutoSlideBanner extends StatefulWidget {
  const _AutoSlideBanner();

  @override
  State<_AutoSlideBanner> createState() => _AutoSlideBannerState();
}

class _AutoSlideBannerState extends State<_AutoSlideBanner> {
  final PageController _pageController = PageController();
  Timer? _timer;
  int _currentPage = 0;

  final List<String> _bannerImages = [
    'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=800',
    'https://images.unsplash.com/photo-1469334031218-e382a71b716b?w=800',
    'https://images.unsplash.com/photo-1445205170230-053b83016050?w=800',
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 2), (Timer timer) {
      if (_currentPage < _bannerImages.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }
      if (_pageController.hasClients) {
        _pageController.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          height: 480,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemCount: _bannerImages.length,
            itemBuilder: (context, index) {
              return CachedNetworkImage(imageUrl: _bannerImages[index],
                fit: BoxFit.cover,
                errorWidget: (context, url, error) => Container(color: AppTheme.grey),
              );
            },
          ),
        ),
        Container(
          height: 480,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.transparent, Colors.black.withValues(alpha:0.6)],
            ),
          ),
        ),
        Positioned(
          bottom: 80,
          left: 20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Fashion\nsale',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.w900,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  context.findAncestorStateOfType<MainScreenState>()?.switchTab(1);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  minimumSize: const Size(80, 36),
                ),
                child: const Text('Check', style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}


