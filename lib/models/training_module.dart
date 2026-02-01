class AffiliateProduct {
  final String name;
  final String price;
  final String image;
  final double rating;
  final int reviews;
  final String description;
  final String affiliateLink;
  AffiliateProduct({
    required this.name,
    required this.price,
    required this.image,
    required this.rating,
    required this.reviews,
    required this.description,
    required this.affiliateLink,
  });
}

class TrainingModule {
  final int id;
  final String title;
  final String description;
  final String duration;
  final int progress;
  final String status;
  final int points;
  final int lessons;
  final AffiliateProduct? affiliateProduct;

  TrainingModule({
    required this.id,
    required this.title,
    required this.description,
    required this.duration,
    required this.progress,
    required this.status,
    required this.points,
    required this.lessons,
    this.affiliateProduct,
  });
}
