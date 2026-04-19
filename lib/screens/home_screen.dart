import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:matrimonyapp_design/models/profile_model.dart';
import 'package:matrimonyapp_design/widgets/profile_card_widget.dart';
import 'package:matrimonyapp_design/widgets/bottom_nav_bar.dart';
import 'package:matrimonyapp_design/screens/profile_detail_screen.dart';
import 'package:matrimonyapp_design/screens/update_profile_screen.dart';
import 'package:matrimonyapp_design/screens/view_profile_screen.dart';

import 'offer_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Profile> _allProfiles = Profile.dummyProfiles();
  List<Profile> _filtered = [];
  List<Profile> _shortlistedProfiles = [];
  Set<String> _interestSentProfiles = {};
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  String _filter = '';
  String? _ageRangeFilter;
  int _currentNavIndex = 0;

  final List<String> _tabs = ['MATCHES', 'SHORTLISTED'];

  final PageController _bannerController = PageController();
  int _currentBannerIndex = 0;
  Timer? _bannerTimer;
  final List<OfferBanner> _offers = OfferBanner.allOffers();

  @override
  void initState() {
    super.initState();
    _filtered = List.from(_allProfiles);
    _startBannerRotation();
  }

  void _applyFilters() {
    setState(() {
      _filtered = _allProfiles.where((p) {
        final matchesSearch =
        p.fullName.toLowerCase().contains(_filter.toLowerCase());

        bool matchesAge = true;
        if (_ageRangeFilter != null && _ageRangeFilter != 'all') {
          if (_ageRangeFilter == '18-21') {
            matchesAge = p.age >= 18 && p.age <= 21;
          } else if (_ageRangeFilter == '22-25') {
            matchesAge = p.age >= 22 && p.age <= 25;
          } else if (_ageRangeFilter == '26-29') {
            matchesAge = p.age >= 26 && p.age <= 29;
          } else if (_ageRangeFilter == '30-33') {
            matchesAge = p.age >= 30 && p.age <= 33;
          }
        }

        return matchesSearch && matchesAge;
      }).toList();
    });
  }

  void _onSearchChanged(String value) {
    _filter = value;
    _applyFilters();
  }

  void _onAgeRangeSelected(String? range) {
    setState(() => _ageRangeFilter = range);
    _applyFilters();
  }

  void _onNavTap(int index) {
    setState(() => _currentNavIndex = index);

    if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ViewProfileScreen()),
      );
    }
  }

  void _startBannerRotation() {
    _bannerTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (mounted && _bannerController.hasClients) {
        final nextPage = (_currentBannerIndex + 1) % _offers.length;
        _bannerController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _bannerTimer?.cancel();
    _bannerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: _tabs.length,
      initialIndex: 0,
      child: Scaffold(
        key: _scaffoldKey,
        backgroundColor: const Color(0xFFF5F5F5),
        body: Column(
          children: [
            _buildHeader(),
            _buildTabBar(),
            const SizedBox(height: 12),
            Expanded(
              child: TabBarView(
                children: [
                  _filtered.isEmpty
                      ? const Center(child: Text('No profiles found'))
                      : ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: _filtered.length,
                    itemBuilder: (context, index) {
                      final profile = _filtered[index];
                      return ProfileCard(
                        profile: profile,
                        isShortlisted: _shortlistedProfiles.contains(profile),
                        isInterestSent: _interestSentProfiles.contains(profile.id),
                        onShortlistChanged: (isShortlisted) {
                          setState(() {
                            if (isShortlisted) {
                              _shortlistedProfiles.add(profile);
                            } else {
                              _shortlistedProfiles.remove(profile);
                            }
                          });
                        },
                        onInterestChanged: (isInterestSent) {
                          setState(() {
                            if (isInterestSent) {
                              _interestSentProfiles.add(profile.id);
                            } else {
                              _interestSentProfiles.remove(profile.id);
                            }
                          });
                        },
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                ProfileDetailScreen(profile: profile),
                          ),
                        ),
                      );
                    },
                  ),
                  _shortlistedProfiles.isEmpty
                      ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.star_border, size: 64, color: Colors.grey),
                        SizedBox(height: 16),
                        Text(
                          'No shortlisted profiles yet',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Tap the star icon on profiles to shortlist them',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  )
                      : ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: _shortlistedProfiles.length,
                    itemBuilder: (context, index) {
                      final profile = _shortlistedProfiles[index];
                      return ProfileCard(
                        profile: profile,
                        isShortlisted: true,
                        isInterestSent: _interestSentProfiles.contains(profile.id),
                        onShortlistChanged: (isShortlisted) {
                          setState(() {
                            if (!isShortlisted) {
                              _shortlistedProfiles.remove(profile);
                            }
                          });
                        },
                        onInterestChanged: (isInterestSent) {
                          setState(() {
                            if (isInterestSent) {
                              _interestSentProfiles.add(profile.id);
                            } else {
                              _interestSentProfiles.remove(profile.id);
                            }
                          });
                        },
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                ProfileDetailScreen(profile: profile),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
        bottomNavigationBar: CustomBottomNavBar(
          currentIndex: _currentNavIndex,
          onTap: _onNavTap,
        ),
        drawer: _buildDrawer(),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFFF6B00), Color(0xFFFF8C00)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
          child: Row(
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => _scaffoldKey.currentState?.openDrawer(),
                    icon: const Icon(Icons.menu, color: Colors.white, size: 26),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  const SizedBox(width: 8),
                  Row(
                    children: [
                      Image.asset(
                        "assets/logo1png.png",
                        height: 32,
                        width: 32,
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'matrmny',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const Spacer(),
              Row(
                children: [
                  SizedBox(
                    width: 50,
                    height: 50,
                    child: PageView.builder(
                      controller: _bannerController,
                      onPageChanged: (i) => setState(() => _currentBannerIndex = i),
                      itemCount: _offers.length,
                      itemBuilder: (context, index) {
                        final offer = _offers[index];
                        return GestureDetector(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => OfferDetailScreen(offer: offer),
                            ),
                          ),
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 2),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: offer.gradientColors,
                              ),
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: offer.gradientColors[0].withOpacity(0.3),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Stack(
                              children: [
                                Positioned(
                                  right: -8,
                                  top: -8,
                                  child: Container(
                                    width: 30,
                                    height: 30,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.white.withOpacity(0.15),
                                    ),
                                  ),
                                ),
                                Center(
                                  child: Text(
                                    offer.emoji,
                                    style: const TextStyle(fontSize: 24),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  PopupMenuButton<String?>(
                    onSelected: _onAgeRangeSelected,
                    icon: const Icon(Icons.filter_alt_outlined,
                        color: Colors.white, size: 26),
                    color: Colors.white,
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    itemBuilder: (_) => const [
                      PopupMenuItem(value: 'all', child: Text('All Ages')),
                      PopupMenuItem(value: '18-21', child: Text('18–21')),
                      PopupMenuItem(value: '22-25', child: Text('22–25')),
                      PopupMenuItem(value: '26-29', child: Text('26–29')),
                      PopupMenuItem(value: '30-33', child: Text('30–33')),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      color: const Color(0xFFFF6B00),
      child: const TabBar(
        labelColor: Colors.white,
        unselectedLabelColor: Colors.white60,
        labelStyle: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.normal,
        ),
        indicator: UnderlineTabIndicator(
          borderSide: BorderSide(color: Colors.white, width: 3),
        ),
        dividerColor: Colors.transparent,
        tabs: [
          Tab(text: 'MATCHES'),
          Tab(text: 'SHORTLISTED'),
        ],
      ),
    );

  }

  Widget _buildDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFF6B00), Color(0xFFFF8C00)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  "assets/logo1png.png",
                  height: 60,
                  width: 60,
                ),
                const SizedBox(height: 10),
                const Text(
                  'matrmny',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.person, color: Color(0xFFFF6B00)),
            title: const Text('Update Profile'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const UpdateProfileScreen()),
              );
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.settings, color: Colors.grey),
            title: const Text('Settings'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.grey),
            title: const Text('Logout'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
    );
  }
}