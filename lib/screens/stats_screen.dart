import 'package:flutter/material.dart';

import '../data/team_data.dart';
import '../models/race_result.dart';
import '../theme/app_theme.dart';
import '../widgets/section_header.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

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
                    'STATISTICS',
                    style: TextStyle(
                      color: AppColors.petronas,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 2.4,
                    ),
                  ),
                  Text(
                    '2026 Season',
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
          const SliverToBoxAdapter(
            child: SectionHeader(
              title: 'Constructors\' Championship',
              subtitle: 'After 3 races',
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: _StandingsCard(),
            ),
          ),
          const SliverToBoxAdapter(
            child: SectionHeader(
              title: 'Recent Races',
              subtitle: 'Mercedes results',
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList.separated(
              itemCount: TeamData.recentResults.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, i) =>
                  _ResultRow(result: TeamData.recentResults[i]),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 120)),
        ],
      ),
    );
  }
}

class _StandingsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final maxPts = TeamData.standings
        .map((s) => s.points)
        .reduce((a, b) => a > b ? a : b);
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          children: [
            for (var i = 0; i < TeamData.standings.length; i++)
              _StandingRow(
                standing: TeamData.standings[i],
                maxPoints: maxPts,
                isLast: i == TeamData.standings.length - 1,
              ),
          ],
        ),
      ),
    );
  }
}

class _StandingRow extends StatelessWidget {
  const _StandingRow({
    required this.standing,
    required this.maxPoints,
    required this.isLast,
  });

  final ConstructorStanding standing;
  final double maxPoints;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final teamColor = Color(standing.color);
    final isMercedes = standing.shortName == 'MER';
    final pct = standing.points / maxPoints;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : const Border(
                bottom: BorderSide(color: AppColors.line, width: 1),
              ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(
                width: 28,
                child: Text(
                  '${standing.position}',
                  style: TextStyle(
                    color: standing.position == 1
                        ? AppColors.gold
                        : AppColors.textMuted,
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                  ),
                ),
              ),
              Container(
                width: 4,
                height: 24,
                decoration: BoxDecoration(
                  color: teamColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  standing.team,
                  style: TextStyle(
                    color: isMercedes ? AppColors.petronas : Colors.white,
                    fontWeight: isMercedes ? FontWeight.w900 : FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
              ),
              Text(
                standing.points.toStringAsFixed(0),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                ),
              ),
              const SizedBox(width: 4),
              const Text(
                'PTS',
                style: TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.only(left: 44),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(2),
              child: LinearProgressIndicator(
                value: pct,
                minHeight: 4,
                backgroundColor: AppColors.line,
                valueColor: AlwaysStoppedAnimation<Color>(teamColor),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultRow extends StatelessWidget {
  const _ResultRow({required this.result});
  final RaceResult result;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.charcoal,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.line),
      ),
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.slate,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.line),
            ),
            alignment: Alignment.center,
            child: Text(result.flag, style: const TextStyle(fontSize: 20)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  result.grandPrix,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${result.circuit} · ${result.date}',
                  style: const TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          _PosBadge(label: '63', position: result.russellPosition),
          const SizedBox(width: 6),
          _PosBadge(label: '12', position: result.antonelliPosition),
        ],
      ),
    );
  }
}

class _PosBadge extends StatelessWidget {
  const _PosBadge({required this.label, required this.position});
  final String label;
  final int? position;

  @override
  Widget build(BuildContext context) {
    Color c;
    if (position == null) {
      c = AppColors.textMuted;
    } else if (position == 1) {
      c = AppColors.gold;
    } else if (position! <= 3) {
      c = AppColors.petronasBright;
    } else if (position! <= 10) {
      c = Colors.white;
    } else {
      c = AppColors.textMuted;
    }
    return Container(
      width: 50,
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: c.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: c.withValues(alpha: 0.4)),
      ),
      child: Column(
        children: [
          Text(
            '#$label',
            style: const TextStyle(
              color: AppColors.textMuted,
              fontSize: 9,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
            ),
          ),
          Text(
            position == null ? 'DNF' : 'P$position',
            style: TextStyle(
              color: c,
              fontWeight: FontWeight.w900,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
