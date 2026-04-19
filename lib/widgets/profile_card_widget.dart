import 'package:flutter/material.dart';
import 'package:matrimonyapp_design/models/profile_model.dart';

enum ProfileBadge { none, premiumMember, assistedMatrimony }

class ProfileCard extends StatefulWidget {
  final Profile profile;
  final VoidCallback? onTap;
  final ProfileBadge badge;
  final bool isShortlisted;
  final ValueChanged<bool>? onShortlistChanged;
  final bool isInterestSent;
  final ValueChanged<bool>? onInterestChanged;

  const ProfileCard({
    super.key,
    required this.profile,
    this.onTap,
    this.badge = ProfileBadge.none,
    this.isShortlisted = false,
    this.onShortlistChanged,
    this.isInterestSent = false,
    this.onInterestChanged,
  });

  @override
  State<ProfileCard> createState() => _ProfileCardState();
}

class _ProfileCardState extends State<ProfileCard> {

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            // ── Top row: photo + details ──────────────────────────────────
            Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPhoto(),
                  const SizedBox(width: 12),
                  Expanded(child: _buildDetails()),
                ],
              ),
            ),
            // ── Divider ──────────────────────────────────────────────────
            Divider(height: 1, color: Colors.grey.shade200),
            // ── Bottom quick-actions ──────────────────────────────────────
            _buildQuickActions(),
          ],
        ),
      ),
    );
  }

  // ── Photo with badge overlay ───────────────────────────────────────────
  Widget _buildPhoto() {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: widget.profile.images.isNotEmpty
              ? Image.asset(
                  widget.profile.images.first,
                  width: 100,
                  height: 120,
                  fit: BoxFit.cover,
                )
              : Container(
                  width: 100,
                  height: 120,
                  color: Colors.grey[300],
                  child: const Icon(Icons.person, size: 48, color: Colors.grey),
                ),
        ),
        if (widget.badge != ProfileBadge.none)
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _buildBadge(),
          ),
      ],
    );
  }

  Widget _buildBadge() {
    final isPremium = widget.badge == ProfileBadge.premiumMember;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 3),
      decoration: BoxDecoration(
        color: isPremium
            ? const Color(0xFF1565C0)
            : const Color(0xFF2E7D32),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(6),
          bottomRight: Radius.circular(6),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            isPremium ? Icons.workspace_premium : Icons.verified_user,
            color: Colors.amber,
            size: 11,
          ),
          const SizedBox(width: 3),
          Text(
            isPremium ? 'PREMIUM MEMBER' : 'ASSISTED',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 8,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetails() {
    final p = widget.profile;
    final ageHeight = '${p.age} Yrs';
    final subInfo = '${p.location} • ${p.profession}';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'K${p.id.padLeft(6, '0')}',
          style: TextStyle(
            color: Colors.grey.shade500,
            fontSize: 11,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          p.fullName,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xFF212121),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          ageHeight,
          style: TextStyle(color: Colors.grey.shade700, fontSize: 12),
        ),
        const SizedBox(height: 2),
        Text(
          subInfo,
          style: TextStyle(color: Colors.grey.shade700, fontSize: 12),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 2),
        Text(
          p.bio,
          style: TextStyle(color: Colors.grey.shade500, fontSize: 11),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 10),
        _buildInterestButton(),
      ],
    );
  }

  Widget _buildInterestButton() {
    if (widget.isInterestSent) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: const Color(0xFF2E7D32),
          borderRadius: BorderRadius.circular(4),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.check_circle, color: Colors.white, size: 14),
            SizedBox(width: 4),
            Text(
              'INTEREST SENT',
              style: TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
      );
    } else {
      return GestureDetector(
        onTap: () => widget.onInterestChanged?.call(true),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFF1565C0), width: 1.5),
            borderRadius: BorderRadius.circular(4),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.send, color: Color(0xFF1565C0), size: 14),
              SizedBox(width: 4),
              Text(
                'SEND INTEREST',
                style: TextStyle(
                  color: Color(0xFF1565C0),
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        ),
      );
    }
  }

  Widget _buildQuickActions() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: Row(
        children: [
          _quickActionBtn(
            icon: widget.isShortlisted ? Icons.star : Icons.star_border,
            label: 'Shortlist',
            color: widget.isShortlisted ? Colors.amber : Colors.grey,
            onTap: () => widget.onShortlistChanged?.call(!widget.isShortlisted),
          ),
          const SizedBox(width: 8),
          _quickActionBtn(
            icon: Icons.chat_bubble_outline,
            label: 'Chat Now',
            color: Colors.grey,
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _quickActionBtn({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          children: [
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: color == Colors.grey ? Colors.grey.shade600 : color,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
