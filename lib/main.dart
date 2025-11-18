import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'cart_controller.dart';
import 'cart_page.dart';
import 'restaurants_page.dart';
import 'widgets/global_fabs.dart';

Future<void> _launchRestaurantsPage(BuildContext context) async {
  final Uri restaurantsUrl = Uri.parse('https://quickserve.in/restaurants');

  final bool launched = await launchUrl(
    restaurantsUrl,
    mode: LaunchMode.externalApplication,
  );

  if (!launched && context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Could not open QuickServe restaurants.'),
      ),
    );
  }
}

Future<void> _openRestaurantsPage(BuildContext context) async {
  try {
    await Navigator.of(context).pushNamed(RestaurantsPage.routeName);
  } catch (_) {
    if (context.mounted) {
      await _launchRestaurantsPage(context);
    }
  }
}

void main() {
  runApp(const QuickServeApp());
}

class QuickServeApp extends StatefulWidget {
  const QuickServeApp({super.key});

  @override
  State<QuickServeApp> createState() => _QuickServeAppState();
}

class _QuickServeAppState extends State<QuickServeApp> {
  final CartController _cartController = CartController();

  @override
  void dispose() {
    _cartController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const brandBrown = Color(0xFF8C3E04);

    return CartProvider(
      controller: _cartController,
      child: MaterialApp(
        title: 'QuickServe',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: brandBrown),
          scaffoldBackgroundColor: Colors.white,
          useMaterial3: true,
          textTheme: Theme.of(context).textTheme.apply(
                fontFamily: 'SF Pro Display',
              ),
        ),
        home: const QuickServeHome(),
        routes: {
          RestaurantsPage.routeName: (context) => const RestaurantsPage(),
          CartPage.routeName: (context) => const CartPage(),
        },
      ),
    );
  }
}

class QuickServeHome extends StatelessWidget {
  const QuickServeHome({super.key});

  static const Color brandBrown = Color(0xFF8C3E04);
  static const Color accentYellow = Color(0xFFFFD54F);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const GlobalFooterNav(isOnHomePage: true),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: const [
              _HeroSection(),
              _WhyChooseSection(),
              _ReadyToSaveSection(),
              _ContactSection(),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection();

  @override
  Widget build(BuildContext context) {
    const Color brandBrown = QuickServeHome.brandBrown;

    return Container(
      width: double.infinity,
      color: brandBrown,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 12,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(
                  5,
                  (index) => const Icon(
                    Icons.star,
                    color: Colors.amber,
                    size: 20,
                  ),
                ),
              ),
              Wrap(
                spacing: 8,
                children: const [
                  _LetterBadge(letter: 'J', color: Color(0xFF00C0F3)),
                  _LetterBadge(letter: 'S', color: Color(0xFF6A3DF3)),
                  _LetterBadge(letter: 'A', color: Color(0xFFFF5D8E)),
                  _LetterBadge(letter: 'M', color: Color(0xFFFFB347)),
                  _LetterBadge(letter: '+', color: Color(0xFF6A3DF3)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Trusted by 1200+ happy customers',
            style: TextStyle(color: Colors.white70),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          Wrap(
            runSpacing: 12,
            children: const [
              _HeroHeadline(text: 'Good food.', highlight: false),
              _HeroHeadline(text: 'Best Restaurants.', highlight: true),
              _HeroHeadline(text: 'Smaller bill.', highlight: false),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'QuickServe delivers your favorite food at upto 20% lower prices '
            'than other food delivery apps. More taste, less spend!',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: brandBrown,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            onPressed: () => _openRestaurantsPage(context),
            child: const Text(
              'Order Now',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroHeadline extends StatelessWidget {
  const _HeroHeadline({required this.text, required this.highlight});

  final String text;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: TextStyle(
        color: highlight ? QuickServeHome.accentYellow : Colors.white,
        fontSize: 42,
        fontWeight: FontWeight.w800,
        height: 1.2,
      ),
    );
  }
}

class _WhyChooseSection extends StatelessWidget {
  const _WhyChooseSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          const EdgeInsets.only(top: 48, left: 24, right: 24, bottom: 24),
      child: Column(
        children: [
          Text(
            'Why Choose QuickServe?',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          Wrap(
            spacing: 24,
            runSpacing: 24,
            children: const [
              _FeatureCard(
                icon: Icons.monetization_on,
                title: 'Lower Prices',
                description:
                    'Save up to 20% on every order compared to other delivery platforms. More food for your money!',
              ),
              _FeatureCard(
                icon: Icons.favorite,
                title: 'Quality Restaurants',
                description:
                    'Carefully curated selection of the best local restaurants with top-rated food quality.',
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Started by NIT Rourkela students.',
            style: TextStyle(fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: QuickServeHome.accentYellow.withOpacity(0.2),
            child: Icon(icon, color: QuickServeHome.brandBrown, size: 28),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}

class _ReadyToSaveSection extends StatelessWidget {
  const _ReadyToSaveSection();

  @override
  Widget build(BuildContext context) {
    const Color brandBrown = QuickServeHome.brandBrown;

    return Container(
      color: brandBrown,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
      child: Column(
        children: [
          const Text(
            'Ready to save on your next meal?',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.w800,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          const Text(
            'Join thousands of satisfied customers who are already saving money '
            'on delicious food delivery.',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: brandBrown,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            onPressed: () => _openRestaurantsPage(context),
            child: const Text(
              'Start Ordering Today',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactSection extends StatelessWidget {
  const _ContactSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        children: [
          const Divider(thickness: 1),
          const SizedBox(height: 24),
          const Text(
            'Contact Us',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 24,
            runSpacing: 12,
            children: const [
              _ContactItem(
                icon: Icons.phone,
                label: '+91 7007063904',
              ),
              _ContactItem(
                icon: Icons.location_on,
                label: 'TI-119, FTBI, NIT Rourkela, Odisha',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ContactItem extends StatelessWidget {
  const _ContactItem({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: 20,
          backgroundColor: QuickServeHome.brandBrown.withOpacity(0.1),
          child: Icon(icon, color: QuickServeHome.brandBrown),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}

class _LetterBadge extends StatelessWidget {
  const _LetterBadge({required this.letter, required this.color});

  final String letter;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 16,
      backgroundColor: color,
      child: Text(
        letter,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}