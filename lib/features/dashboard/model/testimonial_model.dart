/// Cloudinary http URL ko https banata hai (web/Android me block na ho)
String _secure(dynamic url) =>
    (url?.toString() ?? '').trim().replaceFirst('http://', 'https://');

class TestimonialModel {
  final int id;
  final String studentName;
  final String rankOrTag;
  final String examLabel;
  final String photoUrl;
  final String quote;
  final int rating;
  final bool isActive;

  const TestimonialModel({
    required this.id,
    required this.studentName,
    required this.rankOrTag,
    required this.examLabel,
    required this.photoUrl,
    required this.quote,
    required this.rating,
    required this.isActive,
  });

  factory TestimonialModel.fromJson(Map<String, dynamic> json) {
    return TestimonialModel(
      id: int.tryParse(json['id']?.toString() ?? '') ?? 0,
      studentName: (json['reviewer_name']?.toString() ?? '').trim(),
      rankOrTag: (json['achievement']?.toString() ?? '').trim(),
      examLabel: (json['exam_details']?.toString() ?? '').trim(),
      photoUrl: _secure(json['image']),
      quote: (json['comment']?.toString() ?? '').trim(),
      rating: int.tryParse(json['rating']?.toString() ?? '') ?? 5,
      isActive: json['is_active'] == true,
    );
  }
}

class SelectionMediaModel {
  final int id;
  final String imageUrl;
  final String videoUrl;

  const SelectionMediaModel({
    required this.id,
    required this.imageUrl,
    required this.videoUrl,
  });

  bool get isVideo => videoUrl.isNotEmpty;

  factory SelectionMediaModel.fromJson(Map<String, dynamic> json) {
    return SelectionMediaModel(
      id: int.tryParse(json['id']?.toString() ?? '') ?? 0,
      imageUrl: _secure(json['image']),
      videoUrl: (json['video_url']?.toString() ?? '').trim(),
    );
  }
}

class TestimonialsResponse {
  final String headline;
  final String description;
  final List<SelectionMediaModel> media;
  final List<TestimonialModel> testimonials;

  const TestimonialsResponse({
    this.headline = '',
    this.description = '',
    this.media = const [],
    this.testimonials = const [],
  });

  factory TestimonialsResponse.fromJson(Map<String, dynamic> json) {
    final selection = json['selection'] is Map ? json['selection'] as Map : {};

    List<T> parse<T>(dynamic raw, T Function(Map<String, dynamic>) fromJson) =>
        raw is List
            ? raw
            .whereType<Map>()
            .map((e) => fromJson(Map<String, dynamic>.from(e)))
            .toList()
            : <T>[];

    return TestimonialsResponse(
      headline: (selection['headline']?.toString() ?? '').trim(),
      description: (selection['short_description']?.toString() ?? '').trim(),
      media: parse(selection['data'], SelectionMediaModel.fromJson)
          .where((m) => m.imageUrl.isNotEmpty || m.videoUrl.isNotEmpty)
          .toList(),
      testimonials: parse(json['results'], TestimonialModel.fromJson),
    );
  }
}