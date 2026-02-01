class Victim {
  final int id;
  final String name;
  final String needType;
  final String urgency;
  final String distance;
  final String time;
  final String address;
  final List<String> mediaUrls;

  Victim({
    required this.id,
    required this.name,
    required this.needType,
    required this.urgency,
    required this.distance,
    required this.time,
    required this.address,
    required this.mediaUrls,
  });
}
