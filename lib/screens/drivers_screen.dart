import 'package:flutter/material.dart';

import '../data/team_data.dart';
import '../models/driver.dart';
import '../theme/app_theme.dart';
import '../widgets/section_header.dart';
import '../widgets/team_image.dart';
import 'driver_detail_screen.dart';

class DriversScreen extends StatelessWidget {
  const DriversScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 110,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
              title: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'THE DRIVERS',
                    style: TextStyle(
                      color: AppColors.petronas,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 2.4,
                    ),
                  ),
                  Text(
                    '2026 Lineup',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
            sliver: SliverList.separated(
              itemCount: TeamData.drivers.length,
              separatorBuilder: (_, _) => const SizedBox(height: 16),
              itemBuilder: (context, i) =>
                  _DriverCard(driver: TeamData.drivers[i]),
            ),
          ),
          const SliverToBoxAdapter(
            child: SectionHeader(title: 'Quick Comparison'),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: _CompareCard(
                a: TeamData.drivers[0],
                b: TeamData.drivers[1],
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 120)),
        ],
      ),
    );
  }
}

class _DriverCard extends StatelessWidget {
  const _DriverCard({required this.driver});
  final TeamDriver driver;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => DriverDetailScreen(driver: driver),
          ),
        ),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            color: AppColors.charcoal,
            border: Border.all(color: AppColors.line),
          ),
          child: Stack(
            children: [
              Positioned(
                right: -30,
                top: -30,
                child: Container(
                  width: 220,
                  height: 220,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        driver.accent.withValues(alpha: 0.22),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _DriverAvatar(driver: driver, size: 88),
                    const SizedBox(width: 18),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(driver.flag,
                                  style: const TextStyle(fontSize: 16)),
                              const SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  driver.country.toUpperCase(),
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: AppColors.textMuted,
                                    fontSize: 11,
                                    letterSpacing: 1.2,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            driver.firstName,
                            style: const TextStyle(
                              color: AppColors.silver,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            driver.lastName.toUpperCase(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.w900,
                              letterSpacing: -0.5,
                              height: 1.05,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              _MiniStat(
                                  label: 'WIN', value: '${driver.wins}'),
                              const SizedBox(width: 14),
                              _MiniStat(
                                  label: 'POD', value: '${driver.podiums}'),
                              const SizedBox(width: 14),
                              _MiniStat(
                                  label: 'POL', value: '${driver.poles}'),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios_rounded,
                        size: 14, color: AppColors.textMuted),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DriverAvatar extends StatelessWidget {
  const _DriverAvatar({required this.driver, this.size = 64});
  final TeamDriver driver;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(size * 0.28),
              border: Border.all(
                color: driver.accent.withValues(alpha: 0.6),
                width: 1.5,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(size * 0.26),
              child: TeamImage(
                asset: driver.imageAsset,
                placeholderColor: driver.accent,
                placeholderLabel: driver.displayInitials,
              ),
            ),
          ),
          Positioned(
            right: -4,
            bottom: -4,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.black,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: driver.accent),
              ),
              child: Text(
                '${driver.number}',
                style: TextStyle(
                  color: driver.accent,
                  fontSize: size * 0.18,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textMuted,
            fontSize: 10,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.2,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }
}

class _CompareCard extends StatelessWidget {
  const _CompareCard({required this.a, required this.b});
  final TeamDriver a;
  final TeamDriver b;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: _ColumnHeader(name: a.lastName, accent: a.accent),
                ),
                const SizedBox(
                  width: 40,
                  child: Center(
                    child: Text(
                      'VS',
                      style: TextStyle(
                        color: AppColors.textMuted,
                        fontWeight: FontWeight.w900,
                        fontSize: 12,
                        letterSpacing: 1.4,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: _ColumnHeader(
                    name: b.lastName,
                    accent: b.accent,
                    alignEnd: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _CompareRow(
              label: 'Points',
              left: a.points.toStringAsFixed(0),
              right: b.points.toStringAsFixed(0),
              leftBigger: a.points > b.points,
            ),
            _CompareRow(
              label: 'Wins',
              left: '${a.wins}',
              right: '${b.wins}',
              leftBigger: a.wins > b.wins,
            ),
            _CompareRow(
              label: 'Podiums',
              left: '${a.podiums}',
              right: '${b.podiums}',
              leftBigger: a.podiums > b.podiums,
            ),
            _CompareRow(
              label: 'Pole Positions',
              left: '${a.poles}',
              right: '${b.poles}',
              leftBigger: a.poles > b.poles,
              isLast: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _ColumnHeader extends StatelessWidget {
  const _ColumnHeader({
    required this.name,
    required this.accent,
    this.alignEnd = false,
  });
  final String name;
  final Color accent;
  final bool alignEnd;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
          alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Container(
          width: 32,
          height: 3,
          color: accent,
        ),
        const SizedBox(height: 8),
        Text(
          name.toUpperCase(),
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w900,
            fontSize: 14,
            letterSpacing: 0.4,
          ),
        ),
      ],
    );
  }
}

class _CompareRow extends StatelessWidget {
  const _CompareRow({
    required this.label,
    required this.left,
    required this.right,
    required this.leftBigger,
    this.isLast = false,
  });

  final String label;
  final String left;
  final String right;
  final bool leftBigger;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final winColor = AppColors.petronasBright;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : const Border(
                bottom: BorderSide(color: AppColors.line, width: 1),
              ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              left,
              textAlign: TextAlign.start,
              style: TextStyle(
                color: leftBigger ? winColor : Colors.white,
                fontWeight: FontWeight.w900,
                fontSize: 18,
              ),
            ),
          ),
          Expanded(
            child: Text(
              label.toUpperCase(),
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.textMuted,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.2,
              ),
            ),
          ),
          Expanded(
            child: Text(
              right,
              textAlign: TextAlign.end,
              style: TextStyle(
                color: !leftBigger ? winColor : Colors.white,
                fontWeight: FontWeight.w900,
                fontSize: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
