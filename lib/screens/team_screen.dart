import 'package:flutter/material.dart';

import '../data/team_data.dart';
import '../theme/app_theme.dart';
import '../widgets/section_header.dart';
import '../widgets/team_image.dart';

class TeamScreen extends StatelessWidget {
  const TeamScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        slivers: [
          const SliverAppBar(
            pinned: true,
            expandedHeight: 110,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: EdgeInsets.fromLTRB(20, 0, 20, 14),
              title: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'THE TEAM',
                    style: TextStyle(
                      color: AppColors.petronas,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 2.4,
                    ),
                  ),
                  Text(
                    'Silver Arrows',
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
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
              child: _TitleShowcase(),
            ),
          ),
          const SliverToBoxAdapter(
            child: SectionHeader(
              title: 'Car & Factory',
              subtitle: 'Brackley · Brixworth',
            ),
          ),
          const SliverToBoxAdapter(child: _ImageRow()),
          const SliverToBoxAdapter(
            child: SectionHeader(
              title: 'At a glance',
              subtitle: '2026 Season',
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: _FactsCard(),
            ),
          ),
          const SliverToBoxAdapter(
            child: SectionHeader(
              title: 'History',
              subtitle: 'From W196 to M17 E Performance',
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
            sliver: SliverList.separated(
              itemCount: TeamData.history.length,
              separatorBuilder: (_, _) => const SizedBox.shrink(),
              itemBuilder: (context, i) => _TimelineItem(
                milestone: TeamData.history[i],
                isFirst: i == 0,
                isLast: i == TeamData.history.length - 1,
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 120)),
        ],
      ),
    );
  }
}

class _ImageRow extends StatelessWidget {
  const _ImageRow();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: _LabelledImage(
              asset: TeamData.carImage,
              label: 'W17',
              caption: '2026 Car',
              accent: AppColors.petronas,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _LabelledImage(
              asset: TeamData.factoryImage,
              label: 'BRACKLEY',
              caption: 'Factory · UK',
              accent: AppColors.silver,
            ),
          ),
        ],
      ),
    );
  }
}

class _LabelledImage extends StatelessWidget {
  const _LabelledImage({
    required this.asset,
    required this.label,
    required this.caption,
    required this.accent,
  });
  final String asset;
  final String label;
  final String caption;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: SizedBox(
        height: 140,
        child: Stack(
          fit: StackFit.expand,
          children: [
            TeamImage(
              asset: asset,
              placeholderColor: accent,
              placeholderLabel: label,
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.85),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.4,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    caption,
                    style: TextStyle(
                      color: accent,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TitleShowcase extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF073A38), Color(0xFF0B0F12)],
        ),
        border: Border.all(color: AppColors.line),
      ),
      padding: const EdgeInsets.all(22),
      child: Row(
        children: [
          const StarLogo(size: 56),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  TeamData.teamFullName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  TeamData.motto,
                  style: const TextStyle(
                    color: AppColors.petronas,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    _BigStat(
                      number: '${TeamData.constructorTitles}',
                      label: 'CONSTRUCTOR\nTITLES',
                    ),
                    const SizedBox(width: 18),
                    _BigStat(
                      number: '${TeamData.driverTitles}',
                      label: 'DRIVER\nTITLES',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BigStat extends StatelessWidget {
  const _BigStat({required this.number, required this.label});
  final String number;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          number,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 32,
            fontWeight: FontWeight.w900,
            height: 1,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textMuted,
            fontSize: 9,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.4,
            height: 1.2,
          ),
        ),
      ],
    );
  }
}

class _FactsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final items = [
      ('Team Principal', TeamData.teamPrincipal, Icons.account_circle_outlined),
      ('Technical Director', TeamData.technicalDirector, Icons.engineering_outlined),
      ('Chassis', TeamData.chassis, Icons.directions_car_filled_outlined),
      ('Power Unit', TeamData.powerUnit, Icons.bolt_outlined),
      ('Base', TeamData.base, Icons.factory_outlined),
      ('Power Unit Factory', TeamData.powerUnitBase, Icons.precision_manufacturing_outlined),
      ('Tyres', TeamData.tyres, Icons.tire_repair_outlined),
      ('Founded', TeamData.foundedYear, Icons.history_rounded),
    ];
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            for (var i = 0; i < items.length; i++)
              Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  border: i == items.length - 1
                      ? null
                      : const Border(
                          bottom: BorderSide(color: AppColors.line, width: 1),
                        ),
                ),
                child: Row(
                  children: [
                    Icon(items[i].$3, size: 18, color: AppColors.petronas),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        items[i].$1,
                        style: const TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Flexible(
                      child: Text(
                        items[i].$2,
                        textAlign: TextAlign.end,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  const _TimelineItem({
    required this.milestone,
    required this.isFirst,
    required this.isLast,
  });
  final TeamMilestone milestone;
  final bool isFirst;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 36,
            child: Column(
              children: [
                Container(
                  width: 2,
                  height: 14,
                  color: isFirst ? Colors.transparent : AppColors.line,
                ),
                Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: AppColors.black,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.petronas, width: 2),
                  ),
                ),
                Expanded(
                  child: Container(
                    width: 2,
                    color: isLast ? Colors.transparent : AppColors.line,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.charcoal,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.line),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      milestone.year,
                      style: const TextStyle(
                        color: AppColors.petronas,
                        fontWeight: FontWeight.w900,
                        fontSize: 12,
                        letterSpacing: 1.4,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      milestone.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      milestone.description,
                      style: const TextStyle(
                        color: AppColors.silver,
                        fontSize: 13,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
