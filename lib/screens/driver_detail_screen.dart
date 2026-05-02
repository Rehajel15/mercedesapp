import 'package:flutter/material.dart';

import '../models/driver.dart';
import '../theme/app_theme.dart';
import '../widgets/team_image.dart';

class DriverDetailScreen extends StatelessWidget {
  const DriverDetailScreen({super.key, required this.driver});
  final TeamDriver driver;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 320,
            backgroundColor: AppColors.black,
            leading: const BackButton(color: Colors.white),
            actions: [
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.share_rounded, color: Colors.white),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: _DriverHero(driver: driver),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _StatGrid(driver: driver),
                  const SizedBox(height: 24),
                  const Text(
                    'PROFILE',
                    style: TextStyle(
                      color: AppColors.petronas,
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 2.4,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    driver.bio,
                    style: const TextStyle(
                      color: AppColors.silver,
                      fontSize: 14,
                      height: 1.55,
                    ),
                  ),
                  const SizedBox(height: 24),
                  _InfoTile(
                    label: 'Born',
                    value: driver.dateOfBirth,
                    icon: Icons.cake_outlined,
                  ),
                  _InfoTile(
                    label: 'Country',
                    value: '${driver.flag}  ${driver.country}',
                    icon: Icons.public_rounded,
                  ),
                  _InfoTile(
                    label: 'Race Number',
                    value: '#${driver.number}',
                    icon: Icons.tag_rounded,
                  ),
                  _InfoTile(
                    label: 'Career Points',
                    value: driver.points.toStringAsFixed(0),
                    icon: Icons.show_chart_rounded,
                    isLast: true,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DriverHero extends StatelessWidget {
  const _DriverHero({required this.driver});
  final TeamDriver driver;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        TeamImage(
          asset: driver.imageAsset,
          placeholderColor: driver.accent,
          placeholderLabel: driver.lastName,
        ),
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withValues(alpha: 0.35),
                Colors.black.withValues(alpha: 0.15),
                AppColors.black,
              ],
              stops: const [0.0, 0.4, 1.0],
            ),
          ),
        ),
        Positioned(
          right: -60,
          top: 30,
          child: Text(
            '${driver.number}',
            style: TextStyle(
              fontSize: 280,
              fontWeight: FontWeight.w900,
              color: Colors.white.withValues(alpha: 0.08),
              height: 0.85,
              letterSpacing: -10,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 80, 20, 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(driver.flag, style: const TextStyle(fontSize: 18)),
                  const SizedBox(width: 6),
                  Text(
                    driver.country.toUpperCase(),
                    style: const TextStyle(
                      color: AppColors.silver,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                driver.firstName,
                style: const TextStyle(
                  color: AppColors.silver,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                driver.lastName.toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 44,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -2,
                  height: 0.95,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: driver.accent),
                ),
                child: Text(
                  '#${driver.number}  ·  Mercedes-AMG Petronas',
                  style: TextStyle(
                    color: driver.accent,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StatGrid extends StatelessWidget {
  const _StatGrid({required this.driver});
  final TeamDriver driver;

  @override
  Widget build(BuildContext context) {
    final items = [
      _Stat('Wins', '${driver.wins}', Icons.emoji_events_rounded),
      _Stat('Podiums', '${driver.podiums}', Icons.workspace_premium_rounded),
      _Stat('Poles', '${driver.poles}', Icons.flag_rounded),
      _Stat('Points', driver.points.toStringAsFixed(0), Icons.bolt_rounded),
    ];
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.45,
      children: items
          .map(
            (s) => Container(
              decoration: BoxDecoration(
                color: AppColors.charcoal,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.line),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(s.icon, color: driver.accent, size: 22),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.value,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.w900,
                          height: 1,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        s.label.toUpperCase(),
                        style: const TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}

class _Stat {
  const _Stat(this.label, this.value, this.icon);
  final String label;
  final String value;
  final IconData icon;
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.label,
    required this.value,
    required this.icon,
    this.isLast = false,
  });

  final String label;
  final String value;
  final IconData icon;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : const Border(
                bottom: BorderSide(color: AppColors.line, width: 1),
              ),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.petronas),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                color: AppColors.textMuted,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}
