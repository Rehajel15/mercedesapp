import '../models/driver.dart';
import '../models/race_result.dart';
import '../theme/app_theme.dart';

class TeamData {
  static const String teamFullName = 'Mercedes-AMG Petronas F1 Team';
  static const String teamShort = 'Mercedes-AMG Petronas';
  static const String motto = 'A new era begins.';
  static const int constructorTitles = 8;
  static const int driverTitles = 9;
  static const String base = 'Brackley, United Kingdom';
  static const String powerUnitBase = 'Brixworth, United Kingdom';
  static const String teamPrincipal = 'Toto Wolff';
  static const String technicalDirector = 'James Allison';
  static const String chassis = 'W17';
  static const String powerUnit = 'Mercedes-AMG F1 M17 E PERFORMANCE';
  static const String foundedYear = '1954 / 2010';
  static const String tyres = 'Pirelli';
  static const String heroImage = 'assets/images/hero_car.jpg';
  static const String factoryImage = 'assets/images/factory.jpg';
  static const String carImage = 'assets/images/w17.jpg';

  static const List<TeamDriver> drivers = [
    TeamDriver(
      firstName: 'George',
      lastName: 'Russell',
      number: 63,
      country: 'United Kingdom',
      flag: '🇬🇧',
      dateOfBirth: '15 February 1998',
      podiums: 28,
      wins: 6,
      poles: 10,
      points: 815.0,
      championships: 0,
      bio:
          'Mercedes Junior since 2017, F1 debut in 2019 with Williams, '
          'full works driver since 2022. With wins in Canada and Singapore '
          'in 2025 and at the 2026 season opener in Australia, he leads '
          'the team into the new regulations era.',
      accent: AppColors.petronas,
      imageAsset: 'assets/images/russell.jpg',
    ),
    TeamDriver(
      firstName: 'Andrea Kimi',
      lastName: 'Antonelli',
      number: 12,
      country: 'Italy',
      flag: '🇮🇹',
      dateOfBirth: '25 August 2006',
      podiums: 4,
      wins: 2,
      poles: 2,
      points: 152.0,
      championships: 0,
      bio:
          'Mercedes Junior since his karting days, F2 runner-up in 2024, '
          'F1 debut in 2025. In China he became the youngest pole sitter '
          'and race winner in F1 history, won again in Suzuka, and leads '
          'the 2026 Drivers\' Championship after three races.',
      accent: AppColors.petronasBright,
      initials: 'AKA',
      imageAsset: 'assets/images/antonelli.jpg',
    ),
  ];

  // 2026 Constructors' Championship after 3 races (as of pre-Miami).
  // Top 4 with official values; positions 5–6 are conservative estimates.
  static const List<ConstructorStanding> standings = [
    ConstructorStanding(
      position: 1,
      team: 'Mercedes',
      shortName: 'MER',
      points: 135,
      color: 0xFF00D2BE,
    ),
    ConstructorStanding(
      position: 2,
      team: 'Ferrari',
      shortName: 'FER',
      points: 90,
      color: 0xFFDC0000,
    ),
    ConstructorStanding(
      position: 3,
      team: 'McLaren',
      shortName: 'MCL',
      points: 56,
      color: 0xFFFF8000,
    ),
    ConstructorStanding(
      position: 4,
      team: 'Red Bull',
      shortName: 'RBR',
      points: 16,
      color: 0xFF1E41FF,
    ),
    ConstructorStanding(
      position: 5,
      team: 'Williams',
      shortName: 'WIL',
      points: 12,
      color: 0xFF64C4FF,
    ),
    ConstructorStanding(
      position: 6,
      team: 'Aston Martin',
      shortName: 'AMR',
      points: 6,
      color: 0xFF229971,
    ),
  ];

  // Races actually completed in 2026 (as of 1 May 2026 — only the first 3).
  static const List<RaceResult> recentResults = [
    RaceResult(
      round: 3,
      grandPrix: 'Japanese Grand Prix',
      circuit: 'Suzuka International Racing Course',
      flag: '🇯🇵',
      date: '29 March 2026',
      russellPosition: 4,
      antonelliPosition: 1,
    ),
    RaceResult(
      round: 2,
      grandPrix: 'Chinese Grand Prix',
      circuit: 'Shanghai International Circuit',
      flag: '🇨🇳',
      date: '15 March 2026',
      russellPosition: 2,
      antonelliPosition: 1,
    ),
    RaceResult(
      round: 1,
      grandPrix: 'Australian Grand Prix',
      circuit: 'Albert Park Circuit',
      flag: '🇦🇺',
      date: '08 March 2026',
      russellPosition: 1,
      antonelliPosition: 2,
    ),
  ];

  static const NextRace nextRace = NextRace(
    round: 4,
    grandPrix: 'Miami Grand Prix',
    circuit: 'Miami International Autodrome',
    location: 'Miami Gardens, Florida',
    flag: '🇺🇸',
    raceDate: 'Sun, 03 May 2026 · 22:00 CEST',
    daysAway: 2,
  );

  static const List<NewsItem> news = [
    NewsItem(
      tag: 'CHAMPIONSHIP LEAD',
      title: 'Antonelli is the youngest championship leader of all time',
      summary:
          'After wins in Shanghai and Suzuka, the 19-year-old leads the '
          'Drivers\' Championship with 72 points, nine ahead of George Russell.',
      timeAgo: '1 month ago',
    ),
    NewsItem(
      tag: 'TEAM',
      title: 'Three from three: Mercedes wins every season opener',
      summary:
          'Russell wins in Melbourne, Antonelli in China and Japan. The W17 '
          'leads the Constructors\' Championship comfortably with 135 points.',
      timeAgo: '1 month ago',
    ),
    NewsItem(
      tag: 'CALENDAR',
      title: 'Bahrain and Saudi Arabia cancelled – Miami next',
      summary:
          'The races on 12 and 19 April were dropped from the 2026 calendar. '
          'The team travels straight to Florida with a clear points advantage.',
      timeAgo: '2 weeks ago',
    ),
    NewsItem(
      tag: 'TECHNICAL',
      title: 'New M17 E PERFORMANCE power unit sets the benchmark',
      summary:
          'Brixworth delivers the strongest power unit in the field, with a '
          'near 50:50 split between combustion and electric.',
      timeAgo: '3 weeks ago',
    ),
  ];

  static const List<TeamMilestone> history = [
    TeamMilestone(
      year: '1954–1955',
      title: 'Silver Arrows in Formula 1',
      description:
          'With the W196, Mercedes dominates as a works team. Juan Manuel '
          'Fangio wins the Drivers\' Championship in 1954 and 1955.',
    ),
    TeamMilestone(
      year: '2010',
      title: 'Works return',
      description:
          'Mercedes takes over the Brackley team (formerly Brawn GP). '
          'Michael Schumacher and Nico Rosberg open the new chapter.',
    ),
    TeamMilestone(
      year: '2014',
      title: 'Hybrid era begins',
      description:
          'First Constructors\' title of the modern works era and the start '
          'of a historic period of dominance with Lewis Hamilton and Nico Rosberg.',
    ),
    TeamMilestone(
      year: '2014–2021',
      title: '8 Constructors\' titles in a row',
      description:
          'Eight Constructors\' titles back-to-back — a record unmatched in '
          'Formula 1 history at the time.',
    ),
    TeamMilestone(
      year: '2022',
      title: 'Russell takes his first F1 win',
      description:
          'At the São Paulo Grand Prix, George Russell wins his first Formula 1 '
          'race — opening the next generation at Mercedes.',
    ),
    TeamMilestone(
      year: '2025',
      title: 'Antonelli debuts',
      description:
          'Andrea Kimi Antonelli becomes a full-time driver at 18 and takes '
          'his first F1 podium at the Canadian Grand Prix.',
    ),
    TeamMilestone(
      year: '2026',
      title: 'A new era begins',
      description:
          'W17 reveal on 22 January, new power unit with MGU-K up to 350 kW. '
          'Three wins from three season races, both titles in sight.',
    ),
  ];
}

class NextRace {
  const NextRace({
    required this.round,
    required this.grandPrix,
    required this.circuit,
    required this.location,
    required this.flag,
    required this.raceDate,
    required this.daysAway,
  });

  final int round;
  final String grandPrix;
  final String circuit;
  final String location;
  final String flag;
  final String raceDate;
  final int daysAway;
}

class TeamMilestone {
  const TeamMilestone({
    required this.year,
    required this.title,
    required this.description,
  });

  final String year;
  final String title;
  final String description;
}
