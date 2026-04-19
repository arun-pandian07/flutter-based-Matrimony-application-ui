import 'package:flutter/material.dart';



class OfferBanner {
  final String tag;
  final String emoji;
  final String title;
  final String subtitle;
  final String discountLabel;
  final String validity;
  final List<String> features;
  final List<Color> gradientColors;

  const OfferBanner({
    required this.tag,
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.discountLabel,
    required this.validity,
    required this.features,
    required this.gradientColors,
  });

  static List<OfferBanner> allOffers() => [
        OfferBanner(
          tag: "FESTIVAL OFFER",
          emoji: "🪔",
          title: "Diwali Special Sale",
          subtitle:
              "Celebrate the festival of lights with a premium membership at an unbeatable price.",
          discountLabel: "🎉 50% OFF — Limited Time Only!",
          validity: "31st October 2025",
          gradientColors: [
            const Color(0xFFFF6F00),
            const Color(0xFFFFB300),
          ],
          features: [
            "Unlimited profile views",
            "Send unlimited interest requests",
            "Priority listing in search results",
            "Access to verified profiles only",
            "24/7 matchmaking support",
          ],
        ),
        OfferBanner(
          tag: "PREMIUM",
          emoji: "💎",
          title: "Go Premium Today",
          subtitle:
              "Unlock the full power of our platform and find your perfect match faster.",
          discountLabel: "✨ 3 Months Free on Annual Plan",
          validity: "Ongoing — Upgrade anytime",
          gradientColors: [
            const Color(0xFFE91E8C),
            const Color(0xFF9C27B0),
          ],
          features: [
            "See who liked your profile",
            "Advanced filters (height, caste, income)",
            "Video calling with matches",
            "Dedicated relationship manager",
            "Profile boost every week",
          ],
        ),
      ];
}

// ─── Offer Detail Screen ───────────────────────────────────────────────────────

class OfferDetailScreen extends StatelessWidget {
  final OfferBanner offer;
  const OfferDetailScreen({super.key, required this.offer});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      body: Column(
        children: [
          Stack(
            children: [
              Container(
                height: 280,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: offer.gradientColors,
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: -40,
                      right: -40,
                      child: Container(
                        width: 180,
                        height: 180,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.08),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: -30,
                      left: -30,
                      child: Container(
                        width: 140,
                        height: 140,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.06),
                        ),
                      ),
                    ),
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(height: 40),
                          Text(offer.emoji,
                              style: const TextStyle(fontSize: 64)),
                          const SizedBox(height: 12),
                          Text(
                            offer.tag,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 2.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 40,
                left: 10,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back_outlined,
                      color: Colors.white, size: 26),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ],
          ),

          Expanded(
            child: SingleChildScrollView(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                  border: Border.all(color: Colors.pink.shade200, width: 1),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Text(
                        offer.title,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        offer.subtitle,
                        style: TextStyle(
                            fontSize: 14, color: Colors.grey.shade600),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                          gradient:
                              LinearGradient(colors: offer.gradientColors),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          offer.discountLabel,
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 15),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),
                      ),

                      const SizedBox(height: 24),
                      const Text(
                        "What's Included",
                        style: TextStyle(
                            fontSize: 17, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 12),
                      ...offer.features.map((f) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Row(
                              children: [
                                Icon(Icons.check_circle_rounded,
                                    color: offer.gradientColors[0], size: 20),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(f,
                                      style: const TextStyle(
                                          fontSize: 14,
                                          color: Colors.black87),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis),
                                ),
                              ],
                            ),
                          )),

                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.pink.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border:
                              Border.all(color: Colors.pink.shade100),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.timer_outlined,
                                color: Colors.pink.shade400),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                "Valid till: ${offer.validity}",
                                style: TextStyle(
                                    color: Colors.pink.shade700,
                                    fontWeight: FontWeight.w600),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 30),
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                                colors: offer.gradientColors),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content:
                                      Text('You claimed: ${offer.title}! 🎉'),
                                  backgroundColor: Colors.green,
                                ),
                              );
                            },
                            child: const Text(
                              "Claim Offer",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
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
