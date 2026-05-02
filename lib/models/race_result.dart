class RaceResult {
  const RaceResult({
    required this.round,
    required this.grandPrix,
    required this.circuit,
    required this.flag,
    required this.date,
    required this.russellPosition,
    required this.antonelliPosition,
  });

  final int round;
  final String grandPrix;
  final String circuit;
  final String flag;
  final String date;
  final int? russellPosition;
  final int? antonelliPosition;
}

class ConstructorStanding {
  const ConstructorStanding({
    required this.position,
    required this.team,
    required this.points,
    required this.color,
    required this.shortName,
  });

  final int position;
  final String team;
  final String shortName;
  final double points;
  final int color;
}

class NewsItem {
  const NewsItem({
    required this.tag,
    required this.title,
    required this.summary,
    required this.timeAgo,
  });

  final String tag;
  final String title;
  final String summary;
  final String timeAgo;
}
