import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../widgets/live_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const _streams = [
    'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=600&q=80',
    'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=600&q=80',
    'https://images.unsplash.com/photo-1502823403499-6ccfcf4fb453?auto=format&fit=crop&w=600&q=80',
    'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=600&q=80',
    'https://images.unsplash.com/photo-1488426862026-3ee34a7d66df?auto=format&fit=crop&w=600&q=80',
    'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?auto=format&fit=crop&w=600&q=80',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            bottom: false,
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 10),
                  sliver: SliverToBoxAdapter(child: _Header()),
                ),
                const SliverPadding(
                  padding: EdgeInsets.fromLTRB(20, 16, 0, 0),
                  sliver: SliverToBoxAdapter(child: _Tabs()),
                ),
                const SliverPadding(
                  padding: EdgeInsets.fromLTRB(20, 22, 0, 22),
                  sliver: SliverToBoxAdapter(child: _Countries()),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 132),
                  sliver: SliverGrid.builder(
                    itemCount: _streams.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 14,
                          childAspectRatio: .68,
                        ),
                    itemBuilder: (context, index) {
                      return LiveCard(imageUrl: _streams[index]);
                    },
                  ),
                ),
              ],
            ),
          ),
          const Positioned(left: 0, right: 0, bottom: 0, child: _BottomNav()),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(AppAssets.aliveLogo, width: 58, height: 58),
        const Spacer(),
        _RoundIcon(
          icon: Icons.notifications_none_rounded,
          background: const Color(0xFFF5F5F5),
          foreground: AppColors.muted,
          badge: '3',
        ),
        const SizedBox(width: 14),
        const _RoundIcon(
          icon: Icons.backpack_outlined,
          background: AppColors.green,
          foreground: Colors.white,
        ),
      ],
    );
  }
}

class _RoundIcon extends StatelessWidget {
  const _RoundIcon({
    required this.icon,
    required this.background,
    required this.foreground,
    this.badge,
  });

  final IconData icon;
  final Color background;
  final Color foreground;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 58,
          height: 58,
          decoration: BoxDecoration(
            color: background,
            shape: BoxShape.circle,
            boxShadow: const [
              BoxShadow(
                color: Color(0x1608B22F),
                blurRadius: 18,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: Icon(icon, color: foreground, size: 30),
        ),
        if (badge != null)
          Positioned(
            top: -3,
            right: 3,
            child: Container(
              width: 25,
              height: 25,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                color: Color(0xFFFF1717),
                shape: BoxShape.circle,
              ),
              child: Text(
                badge!,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 13,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _Tabs extends StatelessWidget {
  const _Tabs();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Text(
          'Stream',
          style: TextStyle(
            color: AppColors.green,
            fontSize: 24,
            fontWeight: FontWeight.w900,
          ),
        ),
        SizedBox(width: 34),
        Text('Hot', style: _inactiveStyle),
        SizedBox(width: 34),
        Text('Follow', style: _inactiveStyle),
      ],
    );
  }

  static const _inactiveStyle = TextStyle(
    color: AppColors.muted,
    fontSize: 23,
    fontWeight: FontWeight.w500,
  );
}

class _Countries extends StatelessWidget {
  const _Countries();

  static const countries = [
    ('🌐', 'Global', true),
    ('🇮🇳', 'India', false),
    ('🇵🇭', 'Philippines', false),
    ('🇧🇷', 'Brazil', false),
    ('🇻🇳', 'Vietnam', false),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: countries.length,
        separatorBuilder: (context, index) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final country = countries[index];
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: country.$3 ? const Color(0xFFEFFFF0) : Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: country.$3 ? AppColors.green : const Color(0xFFE9E9E9),
                width: 1.4,
              ),
            ),
            child: Row(
              children: [
                Text(country.$1, style: const TextStyle(fontSize: 18)),
                const SizedBox(width: 8),
                Text(
                  country.$2,
                  style: TextStyle(
                    color: country.$3 ? AppColors.ink : AppColors.muted,
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  const _BottomNav();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 126,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Positioned.fill(top: 22, child: CustomPaint(painter: _NavPainter())),
          Container(
            width: 82,
            height: 82,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Color(0x33000000),
                  blurRadius: 12,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: const Icon(
              Icons.settings_input_antenna,
              color: AppColors.green,
              size: 36,
            ),
          ),
          const Positioned(
            left: 0,
            right: 0,
            bottom: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavItem(icon: Icons.home_rounded, label: 'Home', active: true),
                _NavItem(icon: Icons.celebration_outlined, label: 'Party'),
                SizedBox(
                  width: 72,
                  child: Text(
                    'Go Live',
                    textAlign: TextAlign.center,
                    style: _navText,
                  ),
                ),
                _NavItem(icon: Icons.near_me_outlined, label: 'Chats'),
                _NavItem(icon: Icons.person_outline, label: 'Profile'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    this.active = false,
  });

  final IconData icon;
  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 66,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: active ? 30 : 28),
          const SizedBox(height: 7),
          Text(label, style: _navText, overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}

const _navText = TextStyle(
  color: Colors.white,
  fontWeight: FontWeight.w800,
  fontSize: 15,
);

class _NavPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = const LinearGradient(
        colors: [AppColors.acid, AppColors.green],
      ).createShader(Offset.zero & size);
    final center = size.width / 2;
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(center - 82, 0)
      ..cubicTo(center - 55, 0, center - 55, 58, center, 58)
      ..cubicTo(center + 55, 58, center + 55, 0, center + 82, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
