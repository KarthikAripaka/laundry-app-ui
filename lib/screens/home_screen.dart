import 'package:flutter/material.dart';
import 'package:laundry/model/service_model.dart';
import 'package:provider/provider.dart';

import '../providers/offers_provider.dart';
import '../providers/booking_provider.dart';
import '../widgets/banner_card.dart';
import '../widgets/section_header.dart';
import '../widgets/service_tile.dart';
import '../widgets/offer_card_gradient.dart';
import '../widgets/recent_order_card.dart';
import '../widgets/quick_actions_list.dart';
import '../widgets/promo_card.dart';
import '../widgets/testimonial_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  static const double horizontalPadding = 16;
  static const double verticalSpacing = 18;

  void _onBottomNavTap(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final offersProv = Provider.of<OffersProvider>(context);
    final bookingProv = Provider.of<BookingProvider>(context, listen: false);

    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FB),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(110),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: horizontalPadding, vertical: 10),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 22,
                        backgroundImage:
                            AssetImage('assets/images/profile.png'),
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Welcome, Karthik',
                                style: TextStyle(fontWeight: FontWeight.w600)),
                            SizedBox(height: 4),
                            Text('India, 10001',
                                style: TextStyle(
                                    color: Colors.grey, fontSize: 12)),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.notifications_none),
                        onPressed: () {},
                      )
                    ],
                  ),
                  const SizedBox(height: 10),
                  Material(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    child: const TextField(
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(horizontal: 14),
                        border: InputBorder.none,
                        hintText: 'Search for services...',
                        prefixIcon: Icon(Icons.search),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
      body: Expanded(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 90),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 140,
                child: PageView.builder(
                  itemCount: 3,
                  controller: PageController(viewportFraction: 0.93),
                  itemBuilder: (_, __) => Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: const BannerCard(),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: horizontalPadding),
                child: SectionHeader(title: 'Our services', onViewAll: () {}),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: defaultServices.map((s) {
                    return Expanded(
                      child: ServiceTile(
                        title: s.title,
                        iconPath: s.iconPath,
                        onTap: () {
                          bookingProv.reset();
                          if (Navigator.canPop(context)) {
                            Navigator.popAndPushNamed(context, '/book');
                          } else {
                            Navigator.pushNamed(context, '/book');
                          }
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: verticalSpacing),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: horizontalPadding),
                child: SectionHeader(title: 'Offer Zone', onViewAll: () {}),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 160,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  scrollDirection: Axis.horizontal,
                  itemCount: offersProv.offers.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (_, i) {
                    final off = offersProv.offers[i];
                    return OfferCardGradient(
                      title: off.title,
                      subtitle: off.subtitle,
                      price: off.price,
                      gradient: off.gradient,
                      onTap: () {
                        offersProv.selectOffer(off);
                        bookingProv.reset();
                        Navigator.pushNamed(context, '/book');
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: verticalSpacing),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: horizontalPadding),
                child: SectionHeader(title: 'Recent order', onViewAll: () {}),
              ),
              const SizedBox(height: 8),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                child: RecentOrderCard(
                  orderId: '145670329342',
                  pickupETA: 'Pickup',
                  washingETA: 'Washing',
                  deliveryETA: 'Delivery',
                  progress: 0.45,
                ),
              ),
              const SizedBox(height: verticalSpacing),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: horizontalPadding),
                child: SectionHeader(title: 'Quick actions', onViewAll: () {}),
              ),
              const SizedBox(height: 8),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                child: QuickActionsList(),
              ),
              const SizedBox(height: verticalSpacing),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                child: PromoCard(),
              ),
              const SizedBox(height: verticalSpacing),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: horizontalPadding),
                child: SectionHeader(
                    title: 'What our clients say!!', onViewAll: () {}),
              ),
              const SizedBox(height: 8),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                child: TestimonialTile(
                  name: 'VAHI ',
                  message: 'Very professional and quick turnaround time.',
                  rating: 5,
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onBottomNavTap,
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.local_offer_outlined), label: 'Offers'),
          BottomNavigationBarItem(
              icon: Icon(Icons.add_circle_outline), label: ''),
          BottomNavigationBarItem(
              icon: Icon(Icons.calendar_month_outlined), label: 'Bookings'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}
