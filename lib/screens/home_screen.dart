import 'package:flutter/material.dart';

import '../data/team_data.dart';
import '../models/race_result.dart';
import '../theme/app_theme.dart';
import '../widgets/section_header.dart';
import '../widgets/team_image.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: _HeroHeader()),
          const SliverToBoxAdapter(child: _CarShowcase()),
          const SliverToBoxAdapter(child: _NextRaceCard()),
          SliverToBoxAdapter(
            child: SectionHeader(
              title: 'Last Race',
              subtitle: TeamData.recentResults.first.grandPrix,
            ),
          ),
          const SliverToBoxAdapter(child: _LatestResultCard()),
          const SliverToBoxAdapter(
            child: SectionHeader(
              title: 'News',
              subtitle: 'From the Brackley factory',
            ),
          ),
          SliverList.separated(
            itemCount: TeamData.news.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, i) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: _NewsCard(item: TeamData.news[i]),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 120)),
        ],
      ),
    );
  }
}

class _HeroHeader extends StatelessWidget {
  const _HeroHeader();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 380,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const TeamImage(
            asset: TeamData.heroImage,
            placeholderLabel: 'W17 · 2026 Season',
          ),
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xCC0B0F12),
                  Color(0x550B0F12),
                  Color(0xFF0B0F12),
                ],
                stops: [0.0, 0.45, 1.0],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const StarLogo(size: 32),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'MERCEDES-AMG PETRONAS',
                            style: TextStyle(
                              color: AppColors.petronas,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 2.4,
                            ),
                          ),
                          Text(
                            'F1 Team',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.notifications_none_rounded),
                      color: Colors.white,
                    ),
                  ],
                ),
                const Spacer(),
                RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 38,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -1.4,
                      height: 1.05,
                    ),
                    children: [
                      TextSpan(text: 'One Team.\n'),
                      TextSpan(
                        text: 'One Star.',
                        style: TextStyle(color: AppColors.petronasBright),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  '2026 Season · Brackley & Brixworth',
                  style: TextStyle(color: AppColors.silver, fontSize: 13),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: const [
                    StatPill(
                        label: 'P',
                        value: '2',
                        icon: Icons.emoji_events_outlined),
                    StatPill(label: 'PTS', value: '378'),
                    StatPill(
                        label: 'WIN', value: '1', icon: Icons.flag_outlined),
                    StatPill(label: 'POD', value: '4'),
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

class _CarShowcase extends StatelessWidget {
  const _CarShowcase();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: SizedBox(
          height: 160,
          child: Stack(
            fit: StackFit.expand,
            children: [
              const TeamImage(
                asset: TeamData.carImage,
                placeholderLabel: 'W17',
                placeholderColor: AppColors.petronasBright,
              ),
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [Color(0xCC0B0F12), Color(0x000B0F12)],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.petronas,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        '2026 CAR',
                        style: TextStyle(
                          color: AppColors.black,
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.6,
                        ),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'W17',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            height: 1,
                            letterSpacing: -1,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'M17 E PERFORMANCE · Pirelli',
                          style: TextStyle(
                            color: AppColors.silver,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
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

class _NextRaceCard extends StatelessWidget {
  const _NextRaceCard();

  @override
  Widget build(BuildContext context) {
    final race = TeamData.nextRace;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF073A38), Color(0xFF0B0F12)],
          ),
          border: Border.all(color: AppColors.petronas.withValues(alpha: 0.4)),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.petronas,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'NEXT RACE · R${race.round}',
                    style: const TextStyle(
                      color: AppColors.black,
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.4,
                    ),
                  ),
                ),
                const Spacer(),
                Text(race.flag, style: const TextStyle(fontSize: 28)),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              race.grandPrix,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w900,
                letterSpacing: -0.4,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              race.circuit,
              style: const TextStyle(
                color: AppColors.silver,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                const Icon(Icons.schedule_rounded,
                    size: 16, color: AppColors.petronas),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    race.raceDate,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _CountdownBubble(value: race.daysAway, label: 'DAYS'),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.calendar_month_outlined, size: 18),
                    label: const Text('Add to calendar'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CountdownBubble extends StatelessWidget {
  const _CountdownBubble({required this.value, required this.label});
  final int value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 76,
      height: 56,
      decoration: BoxDecoration(
        color: AppColors.black,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '$value',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w900,
              height: 1,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.petronas,
              fontSize: 9,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _LatestResultCard extends StatelessWidget {
  const _LatestResultCard();

  @override
  Widget build(BuildContext context) {
    final r = TeamData.recentResults.first;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(r.flag, style: const TextStyle(fontSize: 24)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      r.grandPrix,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  Text(
                    'R${r.round}',
                    style: const TextStyle(
                      color: AppColors.textMuted,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '${r.circuit} · ${r.date}',
                style: const TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 16),
              _DriverResultRow(
                name: 'G. Russell',
                number: 63,
                position: r.russellPosition,
              ),
              const SizedBox(height: 10),
              _DriverResultRow(
                name: 'A. K. Antonelli',
                number: 12,
                position: r.antonelliPosition,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DriverResultRow extends StatelessWidget {
  const _DriverResultRow({
    required this.name,
    required this.number,
    required this.position,
  });

  final String name;
  final int number;
  final int? position;

  @override
  Widget build(BuildContext context) {
    Color posColor() {
      if (position == null) return AppColors.textMuted;
      if (position == 1) return AppColors.gold;
      if (position! <= 3) return AppColors.petronasBright;
      if (position! <= 10) return Colors.white;
      return AppColors.textMuted;
    }

    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: AppColors.slate,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.line),
          ),
          alignment: Alignment.center,
          child: Text(
            '$number',
            style: const TextStyle(
              color: AppColors.petronas,
              fontWeight: FontWeight.w900,
              fontSize: 14,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            name,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 14,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: posColor().withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: posColor().withValues(alpha: 0.4)),
          ),
          child: Text(
            position == null ? 'DNF' : 'P$position',
            style: TextStyle(
              color: posColor(),
              fontWeight: FontWeight.w900,
              fontSize: 12,
              letterSpacing: 0.6,
            ),
          ),
        ),
      ],
    );
  }
}

class _NewsCard extends StatelessWidget {
  const _NewsCard({required this.item});
  final NewsItem item;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.petronas.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(
                      color: AppColors.petronas.withValues(alpha: 0.4),
                    ),
                  ),
                  child: Text(
                    item.tag,
                    style: const TextStyle(
                      color: AppColors.petronas,
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.4,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  item.timeAgo,
                  style: const TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              item.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w800,
                height: 1.25,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              item.summary,
              style: const TextStyle(
                color: AppColors.silver,
                fontSize: 13,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
