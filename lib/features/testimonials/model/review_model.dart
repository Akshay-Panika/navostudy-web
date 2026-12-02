class ReviewModel {
  final int id;
  final String reviewerName;
  final String? image;
  final int rating;
  final String comment;
  final bool isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  ReviewModel({
    required this.id,
    required this.reviewerName,
    this.image,
    required this.rating,
    required this.comment,
    required this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      id: int.tryParse(json['id']?.toString() ?? '') ?? 0,
      reviewerName: json['reviewer_name']?.toString() ?? '',
      image: json['image']?.toString(),
      rating: int.tryParse(json['rating']?.toString() ?? '') ?? 5,
      comment: json['comment']?.toString() ?? '',
      isActive: json['is_active'] == true,
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'].toString())
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.tryParse(json['updated_at'].toString())
          : null,
    );
  }
}