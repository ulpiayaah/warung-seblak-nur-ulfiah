import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const SeblakApp());
}

class SeblakApp extends StatelessWidget {
  const SeblakApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Warung Seblak Nur Ulfiah',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Arial',
        scaffoldBackgroundColor: AppColors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.terracotta,
          primary: AppColors.terracotta,
          secondary: AppColors.orangeSoft,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}

class AppColors {
  static const Color terracotta = Color(0xFFC65A3A);
  static const Color terracottaDark = Color(0xFF9E3F28);
  static const Color white = Color(0xFFFFFFFF);
  static const Color cream = Color(0xFFFFF4EE);
  static const Color textDark = Color(0xFF2B2B2B);
  static const Color orangeSoft = Color(0xFFF4A261);
  static const Color greySoft = Color(0xFFF6F1EE);
}

class SeblakMenu {
  final String name;
  final String category;
  final int price;
  final String image;
  final IconData icon;
  final String description;

  const SeblakMenu({
    required this.name,
    required this.category,
    required this.price,
    required this.image,
    required this.icon,
    required this.description,
  });
}

class CartItem {
  final SeblakMenu menu;
  int quantity;

  CartItem({
    required this.menu,
    this.quantity = 1,
  });

  int get subtotal => menu.price * quantity;
}

final List<SeblakMenu> seblakMenus = [
  SeblakMenu(
    name: 'Bakso',
    category: 'Topping Utama',
    price: 3000,
    image: 'assets/images/bakso.png',
    icon: Icons.lunch_dining,
    description: 'Bakso kenyal sebagai topping utama yang cocok untuk kuah seblak pedas.',
  ),
  SeblakMenu(
    name: 'Ceker Ayam',
    category: 'Topping Utama',
    price: 4000,
    image: 'assets/images/ceker_ayam.png',
    icon: Icons.set_meal,
    description: 'Ceker ayam empuk dengan rasa gurih yang cocok dipadukan dengan kuah pedas.',
  ),
  SeblakMenu(
    name: 'Crab Stik',
    category: 'Topping Utama',
    price: 4000,
    image: 'assets/images/crab_stik.png',
    icon: Icons.ramen_dining,
    description: 'Crab stik lembut dengan rasa gurih ringan untuk tambahan topping seblak.',
  ),
  SeblakMenu(
    name: 'Kikil',
    category: 'Topping Utama',
    price: 4000,
    image: 'assets/images/kikil.png',
    icon: Icons.restaurant,
    description: 'Kikil empuk dan kenyal, cocok untuk pencinta tekstur gurih dalam seblak.',
  ),
  SeblakMenu(
    name: 'Sosis',
    category: 'Topping Utama',
    price: 3000,
    image: 'assets/images/sosis.png',
    icon: Icons.fastfood,
    description: 'Potongan sosis gurih yang disukai anak muda, mahasiswa, hingga orang tua.',
  ),
  SeblakMenu(
    name: 'Telur',
    category: 'Topping Utama',
    price: 4000,
    image: 'assets/images/telur.png',
    icon: Icons.egg_alt,
    description: 'Telur sebagai topping klasik yang membuat seblak lebih gurih dan mengenyangkan.',
  ),
  SeblakMenu(
    name: 'Jamur Enoki',
    category: 'Topping Sayur',
    price: 4000,
    image: 'assets/images/jamur_enoki.png',
    icon: Icons.grass,
    description: 'Jamur enoki lembut untuk tambahan sayur yang ringan dan nikmat.',
  ),
  SeblakMenu(
    name: 'Sawi',
    category: 'Topping Sayur',
    price: 2000,
    image: 'assets/images/sawi.png',
    icon: Icons.eco,
    description: 'Sawi segar untuk menambah rasa seimbang pada kuah seblak.',
  ),
  SeblakMenu(
    name: 'Saus Cabe Level 1',
    category: 'Topping Pedas',
    price: 1000,
    image: 'assets/images/saus_cabe_level_1.png',
    icon: Icons.local_fire_department,
    description: 'Level pedas ringan, cocok untuk yang ingin rasa pedas tetapi tetap nyaman.',
  ),
  SeblakMenu(
    name: 'Saus Cabe Level 2',
    category: 'Topping Pedas',
    price: 1000,
    image: 'assets/images/saus_cabe_level_2.png',
    icon: Icons.local_fire_department,
    description: 'Level pedas sedang untuk rasa seblak yang lebih berani.',
  ),
  SeblakMenu(
    name: 'Saus Cabe Level 3',
    category: 'Topping Pedas',
    price: 1000,
    image: 'assets/images/saus_cabe_level_3.png',
    icon: Icons.whatshot,
    description: 'Level pedas kuat untuk pencinta seblak dengan sensasi panas.',
  ),
  SeblakMenu(
    name: 'Keju Mozarella',
    category: 'Topping Tambahan',
    price: 5000,
    image: 'assets/images/keju_mozarella.png',
    icon: Icons.icecream,
    description: 'Keju mozarella lembut yang membuat seblak lebih creamy dan modern.',
  ),
  SeblakMenu(
    name: 'Kerupuk Udang',
    category: 'Topping Tambahan',
    price: 2000,
    image: 'assets/images/kerupuk_udang.png',
    icon: Icons.cookie,
    description: 'Kerupuk udang renyah sebagai topping khas yang cocok untuk seblak rumahan.',
  ),
  SeblakMenu(
    name: 'Makaroni',
    category: 'Topping Tambahan',
    price: 2000,
    image: 'assets/images/makaroni.png',
    icon: Icons.dinner_dining,
    description: 'Makaroni lembut sebagai tambahan karbohidrat yang sederhana dan enak.',
  ),
  SeblakMenu(
    name: 'Mie',
    category: 'Topping Tambahan',
    price: 3000,
    image: 'assets/images/mie.png',
    icon: Icons.ramen_dining,
    description: 'Mie sebagai topping favorit agar seblak lebih kenyang dan lengkap.',
  ),
];

String rupiah(int value) {
  final text = value.toString();
  final buffer = StringBuffer();

  int count = 0;
  for (int i = text.length - 1; i >= 0; i--) {
    buffer.write(text[i]);
    count++;
    if (count == 3 && i != 0) {
      buffer.write('.');
      count = 0;
    }
  }

  return 'Rp${buffer.toString().split('').reversed.join()}';
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.terracotta,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 118,
              height: 118,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(36),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.15),
                    blurRadius: 25,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: Image.asset(
                'assets/images/logo.png',
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.ramen_dining,
                    size: 58,
                    color: AppColors.terracotta,
                  );
                },
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'Warung Seblak',
              style: TextStyle(
                color: AppColors.white,
                fontSize: 30,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Nur Ulfiah',
              style: TextStyle(
                color: AppColors.cream,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 30),
            const SizedBox(
              width: 34,
              height: 34,
              child: CircularProgressIndicator(
                color: AppColors.white,
                strokeWidth: 3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

enum PaymentMethod {
  cashier,
  transfer,
}

class _HomePageState extends State<HomePage> {
  final List<CartItem> cart = [];
  int selectedBottomIndex = 0;
  String selectedCategory = 'Semua';
  PaymentMethod selectedPaymentMethod = PaymentMethod.cashier;

  final List<String> categories = [
    'Semua',
    'Topping Utama',
    'Topping Sayur',
    'Topping Pedas',
    'Topping Tambahan',
  ];

  List<SeblakMenu> get filteredMenus {
    if (selectedCategory == 'Semua') return seblakMenus;
    return seblakMenus.where((menu) => menu.category == selectedCategory).toList();
  }

  int get totalItems {
    int total = 0;
    for (final item in cart) {
      total += item.quantity;
    }
    return total;
  }

  int get totalPrice {
    int total = 0;
    for (final item in cart) {
      total += item.subtotal;
    }
    return total;
  }

  void addToCart(SeblakMenu menu) {
    setState(() {
      final index = cart.indexWhere((item) => item.menu.name == menu.name);
      if (index >= 0) {
        cart[index].quantity++;
      } else {
        cart.add(CartItem(menu: menu));
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${menu.name} ditambahkan ke keranjang'),
        backgroundColor: AppColors.terracottaDark,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void increaseItem(CartItem item) {
    setState(() {
      item.quantity++;
    });
  }

  void decreaseItem(CartItem item) {
    setState(() {
      if (item.quantity > 1) {
        item.quantity--;
      } else {
        cart.remove(item);
      }
    });
  }

  void clearCart() {
    setState(() {
      cart.clear();
    });
  }

  String generateQueueNumber() {
    final random = Random();
    final number = 10 + random.nextInt(90);
    return 'SB-$number';
  }

  void openDetail(SeblakMenu menu) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 54,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.black12,
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
              const SizedBox(height: 18),
              Container(
                height: 150,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.cream,
                  borderRadius: BorderRadius.circular(26),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(26),
                  child: Image.asset(
                    menu.image,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(
                        menu.icon,
                        size: 72,
                        color: AppColors.terracotta,
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      menu.name,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textDark,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                    decoration: BoxDecoration(
                      color: AppColors.terracotta.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(99),
                    ),
                    child: Text(
                      menu.category,
                      style: const TextStyle(
                        color: AppColors.terracottaDark,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                menu.description,
                style: const TextStyle(
                  color: Colors.black54,
                  fontSize: 15,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Text(
                    rupiah(menu.price),
                    style: const TextStyle(
                      color: AppColors.terracottaDark,
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const Spacer(),
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      addToCart(menu);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.terracottaDark,
                      foregroundColor: AppColors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    icon: const Icon(Icons.add_shopping_cart),
                    label: const Text(
                      'Tambah',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  void goToPayment() {
    if (cart.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Keranjang masih kosong. Pilih topping terlebih dahulu.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PaymentPage(
          totalPrice: totalPrice,
          selectedMethod: selectedPaymentMethod,
          onMethodChanged: (method) {
            setState(() {
              selectedPaymentMethod = method;
            });
          },
          onPaymentSuccess: () {
            final queueNumber = generateQueueNumber();
            clearCart();

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => SuccessPage(queueNumber: queueNumber),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget watermark() {
    return const Positioned(
      bottom: 8,
      right: 12,
      child: Opacity(
        opacity: 0.36,
        child: Text(
          'Warung Seblak Nur Ulfiah',
          style: TextStyle(
            fontSize: 11,
            color: Colors.black45,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width >= 850;

    return Scaffold(
      bottomNavigationBar: isWide
          ? null
          : BottomNavigationBar(
              currentIndex: selectedBottomIndex,
              selectedItemColor: AppColors.terracottaDark,
              unselectedItemColor: Colors.black45,
              onTap: (index) {
                setState(() {
                  selectedBottomIndex = index;
                });
              },
              items: [
                const BottomNavigationBarItem(
                  icon: Icon(Icons.home_rounded),
                  label: 'Beranda',
                ),
                BottomNavigationBarItem(
                  icon: Badge(
                    isLabelVisible: totalItems > 0,
                    label: Text('$totalItems'),
                    child: const Icon(Icons.shopping_cart_rounded),
                  ),
                  label: 'Keranjang',
                ),
              ],
            ),
      body: Stack(
        children: [
          SafeArea(
            child: isWide
                ? Row(
                    children: [
                      Expanded(
                        flex: 7,
                        child: buildHomeContent(isWide: true),
                      ),
                      Container(
                        width: 1,
                        color: Colors.black.withValues(alpha: 0.06),
                      ),
                      Expanded(
                        flex: 4,
                        child: buildCartContent(isWide: true),
                      ),
                    ],
                  )
                : selectedBottomIndex == 0
                    ? buildHomeContent(isWide: false)
                    : buildCartContent(isWide: false),
          ),
          watermark(),
        ],
      ),
    );
  }

  Widget buildHomeContent({required bool isWide}) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(isWide ? 28 : 18, 20, isWide ? 28 : 18, 10),
            child: buildHeader(),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: isWide ? 28 : 18),
            child: buildHeroCard(),
          ),
        ),
        SliverToBoxAdapter(
          child: const SizedBox(height: 18),
        ),
        SliverToBoxAdapter(
          child: buildCategoryChips(),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(isWide ? 28 : 18, 18, isWide ? 28 : 18, 8),
            child: const Text(
              'Daftar Topping Seblak',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.w900,
                color: AppColors.textDark,
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.fromLTRB(isWide ? 28 : 18, 6, isWide ? 28 : 18, 90),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final menu = filteredMenus[index];
                return MenuCard(
                  menu: menu,
                  onTap: () => openDetail(menu),
                  onAdd: () => addToCart(menu),
                );
              },
              childCount: filteredMenus.length,
            ),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isWide ? 3 : 2,
              mainAxisSpacing: 14,
              crossAxisSpacing: 14,
              childAspectRatio: isWide ? 0.88 : 0.76,
            ),
          ),
        ),
      ],
    );
  }

  Widget buildHeader() {
    return Row(
      children: [
        Container(
          width: 54,
          height: 54,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.cream,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Image.asset(
            'assets/images/logo.png',
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return const Icon(
                Icons.ramen_dining,
                color: AppColors.terracotta,
                size: 30,
              );
            },
          ),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Warung Seblak',
                style: TextStyle(
                  color: AppColors.textDark,
                  fontWeight: FontWeight.w900,
                  fontSize: 21,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'Nur Ulfiah • Pedas hangat rumahan',
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(
            color: AppColors.terracotta.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(99),
          ),
          child: const Row(
            children: [
              Icon(
                Icons.storefront_rounded,
                size: 18,
                color: AppColors.terracottaDark,
              ),
              SizedBox(width: 6),
              Text(
                'Buka',
                style: TextStyle(
                  color: AppColors.terracottaDark,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildHeroCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            AppColors.terracotta,
            AppColors.terracottaDark,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: AppColors.terracotta.withValues(alpha: 0.23),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Pilih topping favoritmu',
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.w900,
                    height: 1.15,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Seblak hangat dengan pilihan topping sederhana, jelas, dan mudah dipesan.',
                  style: TextStyle(
                    color: AppColors.cream,
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 86,
            height: 86,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(28),
            ),
            child: const Icon(
              Icons.ramen_dining,
              color: AppColors.white,
              size: 48,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCategoryChips() {
    return SizedBox(
      height: 46,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          final category = categories[index];
          final selected = selectedCategory == category;

          return ChoiceChip(
            label: Text(category),
            selected: selected,
            showCheckmark: false,
            selectedColor: AppColors.terracotta,
            backgroundColor: AppColors.cream,
            labelStyle: TextStyle(
              color: selected ? AppColors.white : AppColors.terracottaDark,
              fontWeight: FontWeight.w800,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(99),
              side: BorderSide(
                color: selected ? AppColors.terracotta : AppColors.cream,
              ),
            ),
            onSelected: (_) {
              setState(() {
                selectedCategory = category;
              });
            },
          );
        },
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemCount: categories.length,
      ),
    );
  }

  Widget buildCartContent({required bool isWide}) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(isWide ? 24 : 18, 22, isWide ? 24 : 18, 12),
          child: Row(
            children: [
              const Expanded(
                child: Text(
                  'Keranjang Pesanan',
                  style: TextStyle(
                    color: AppColors.textDark,
                    fontSize: 23,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              if (cart.isNotEmpty)
                TextButton.icon(
                  onPressed: clearCart,
                  icon: const Icon(Icons.delete_outline_rounded),
                  label: const Text('Kosongkan'),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.terracottaDark,
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: cart.isEmpty
              ? const EmptyCart()
              : ListView.separated(
                  padding: EdgeInsets.symmetric(horizontal: isWide ? 24 : 18),
                  itemBuilder: (context, index) {
                    final item = cart[index];
                    return CartItemCard(
                      item: item,
                      onIncrease: () => increaseItem(item),
                      onDecrease: () => decreaseItem(item),
                    );
                  },
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemCount: cart.length,
                ),
        ),
        buildCartSummary(),
      ],
    );
  }

  Widget buildCartSummary() {
    return Container(
      margin: const EdgeInsets.fromLTRB(18, 10, 18, 20),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppColors.terracotta.withValues(alpha: 0.12)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Text(
                'Total Item',
                style: TextStyle(
                  color: Colors.black54,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              Text(
                '$totalItems item',
                style: const TextStyle(
                  color: AppColors.textDark,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 9),
          Row(
            children: [
              const Text(
                'Total Harga',
                style: TextStyle(
                  color: Colors.black54,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              Text(
                rupiah(totalPrice),
                style: const TextStyle(
                  color: AppColors.terracottaDark,
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton.icon(
              onPressed: goToPayment,
              icon: const Icon(Icons.payment_rounded),
              label: const Text(
                'Lanjut Pembayaran',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.terracottaDark,
                foregroundColor: AppColors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MenuCard extends StatelessWidget {
  final SeblakMenu menu;
  final VoidCallback onTap;
  final VoidCallback onAdd;

  const MenuCard({
    super.key,
    required this.menu,
    required this.onTap,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.cream,
      borderRadius: BorderRadius.circular(26),
      child: InkWell(
        borderRadius: BorderRadius.circular(26),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(13),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(22),
                    child: Image.asset(
                      menu.image,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(
                          menu.icon,
                          size: 56,
                          color: AppColors.terracotta,
                        );
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                menu.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.textDark,
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                menu.category,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.black45,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 9),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      rupiah(menu.price),
                      style: const TextStyle(
                        color: AppColors.terracottaDark,
                        fontWeight: FontWeight.w900,
                        fontSize: 15,
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: onAdd,
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: AppColors.terracotta,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.add,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CartItemCard extends StatelessWidget {
  final CartItem item;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;

  const CartItemCard({
    super.key,
    required this.item,
    required this.onIncrease,
    required this.onDecrease,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(23),
      ),
      child: Row(
        children: [
          Container(
            width: 62,
            height: 62,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(19),
            ),
            child: Image.asset(
              item.menu.image,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Icon(
                  item.menu.icon,
                  color: AppColors.terracotta,
                  size: 32,
                );
              },
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.menu.name,
                  style: const TextStyle(
                    color: AppColors.textDark,
                    fontSize: 15,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  rupiah(item.subtotal),
                  style: const TextStyle(
                    color: AppColors.terracottaDark,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              QuantityButton(
                icon: Icons.remove,
                onTap: onDecrease,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  '${item.quantity}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                  ),
                ),
              ),
              QuantityButton(
                icon: Icons.add,
                onTap: onIncrease,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class QuantityButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const QuantityButton({
    super.key,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(13),
      onTap: onTap,
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: AppColors.terracottaDark,
          borderRadius: BorderRadius.circular(13),
        ),
        child: Icon(
          icon,
          color: AppColors.white,
          size: 18,
        ),
      ),
    );
  }
}

class EmptyCart extends StatelessWidget {
  const EmptyCart({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: AppColors.cream,
                borderRadius: BorderRadius.circular(30),
              ),
              child: const Icon(
                Icons.shopping_cart_outlined,
                size: 70,
                color: AppColors.terracotta,
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Keranjang masih kosong',
              style: TextStyle(
                color: AppColors.textDark,
                fontSize: 21,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Silakan pilih topping seblak favoritmu terlebih dahulu.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black54,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PaymentPage extends StatefulWidget {
  final int totalPrice;
  final PaymentMethod selectedMethod;
  final ValueChanged<PaymentMethod> onMethodChanged;
  final VoidCallback onPaymentSuccess;

  const PaymentPage({
    super.key,
    required this.totalPrice,
    required this.selectedMethod,
    required this.onMethodChanged,
    required this.onPaymentSuccess,
  });

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  late PaymentMethod method;

  @override
  void initState() {
    super.initState();
    method = widget.selectedMethod;
  }

  void selectMethod(PaymentMethod value) {
    setState(() {
      method = value;
    });
    widget.onMethodChanged(value);
  }

  @override
  Widget build(BuildContext context) {
    final methodText = method == PaymentMethod.cashier ? 'Bayar di Kasir' : 'Transfer';

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Pembayaran',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
        foregroundColor: AppColors.textDark,
        backgroundColor: AppColors.white,
        centerTitle: true,
      ),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.all(18),
            children: [
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: AppColors.cream,
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Ringkasan Pembayaran',
                      style: TextStyle(
                        color: AppColors.textDark,
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Text(
                          'Total yang dibayar',
                          style: TextStyle(
                            color: Colors.black54,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          rupiah(widget.totalPrice),
                          style: const TextStyle(
                            color: AppColors.terracottaDark,
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'Pilih Metode Pembayaran',
                style: TextStyle(
                  color: AppColors.textDark,
                  fontSize: 19,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 12),
              PaymentOptionTile(
                title: 'Bayar di Kasir',
                subtitle: 'Bayar langsung saat pesanan dikonfirmasi di kasir.',
                icon: Icons.point_of_sale_rounded,
                selected: method == PaymentMethod.cashier,
                onTap: () => selectMethod(PaymentMethod.cashier),
              ),
              const SizedBox(height: 12),
              PaymentOptionTile(
                title: 'Transfer',
                subtitle: 'Gunakan metode transfer dan tunjukkan bukti pembayaran.',
                icon: Icons.account_balance_wallet_rounded,
                selected: method == PaymentMethod.transfer,
                onTap: () => selectMethod(PaymentMethod.transfer),
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.greySoft,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Text(
                  method == PaymentMethod.cashier
                      ? 'Instruksi: Silakan menuju kasir untuk melakukan pembayaran. Setelah itu tekan tombol “Bayar Sekarang”.'
                      : 'Instruksi: Transfer sesuai total pembayaran, lalu tekan tombol “Bayar Sekarang” untuk mencetak nomor antrean.',
                  style: const TextStyle(
                    color: Colors.black54,
                    height: 1.45,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 90),
            ],
          ),
          Positioned(
            left: 18,
            right: 18,
            bottom: 20,
            child: SizedBox(
              height: 56,
              child: ElevatedButton.icon(
                onPressed: widget.onPaymentSuccess,
                icon: const Icon(Icons.check_circle_rounded),
                label: Text(
                  'Bayar Sekarang • $methodText',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.terracottaDark,
                  foregroundColor: AppColors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(19),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PaymentOptionTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const PaymentOptionTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.terracotta : AppColors.cream,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: selected
                      ? Colors.white.withValues(alpha: 0.18)
                      : AppColors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(
                  icon,
                  color: selected ? AppColors.white : AppColors.terracottaDark,
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: selected ? AppColors.white : AppColors.textDark,
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: selected ? AppColors.cream : Colors.black54,
                        height: 1.35,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                selected ? Icons.radio_button_checked : Icons.radio_button_off,
                color: selected ? AppColors.white : AppColors.terracottaDark,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SuccessPage extends StatelessWidget {
  final String queueNumber;

  const SuccessPage({
    super.key,
    required this.queueNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            children: [
              const Spacer(),
              Container(
                width: 128,
                height: 128,
                decoration: BoxDecoration(
                  color: AppColors.cream,
                  borderRadius: BorderRadius.circular(40),
                ),
                child: const Icon(
                  Icons.check_circle_rounded,
                  color: AppColors.terracotta,
                  size: 82,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Pembayaran Berhasil',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textDark,
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Nomor antrean anda:',
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 34, vertical: 18),
                decoration: BoxDecoration(
                  color: AppColors.terracotta,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Text(
                  queueNumber,
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 22),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.cream,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Text(
                  'Pesanan anda sedang dibuat. Tunggu pelayan mengantar makanan anda di meja anda 😊.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.textDark,
                    fontSize: 16,
                    height: 1.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const HomePage()),
                      (route) => false,
                    );
                  },
                  icon: const Icon(Icons.home_rounded),
                  label: const Text(
                    'Kembali ke Beranda',
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 16,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.terracottaDark,
                    foregroundColor: AppColors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(19),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Opacity(
                opacity: 0.45,
                child: Text(
                  'Warung Seblak Nur Ulfiah',
                  style: TextStyle(
                    color: Colors.black45,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}