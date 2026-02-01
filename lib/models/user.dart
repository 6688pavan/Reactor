class User {
  final String name;
  final String phone;
  final String email;
  final String verificationStatus;
  final String affiliation;
  final String skillLevel;
  final List<String> responderTypes;
  final String operationalArea;
  final String joinedDate;
  final int missions;
  final int points;
  final double rating;

  User({
    required this.name,
    required this.phone,
    required this.email,
    required this.verificationStatus,
    required this.affiliation,
    required this.skillLevel,
    required this.responderTypes,
    required this.operationalArea,
    required this.joinedDate,
    required this.missions,
    required this.points,
    required this.rating
  });
}
