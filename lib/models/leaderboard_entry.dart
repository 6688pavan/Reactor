class LeaderboardEntry {
  final int rank;
  final String name;
  final int points;
  final int missions;
  final String avatar;
  final bool isCurrentUser;

  LeaderboardEntry({
    required this.rank,
    required this.name,
    required this.points,
    required this.missions,
    required this.avatar,
    this.isCurrentUser = false,
  });
}
