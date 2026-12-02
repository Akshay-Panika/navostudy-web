class StaffProfileModel {
  final int id;
  final String name;
  final String role;
  final String? image;
  final String? instagramUrl;
  final String? facebookUrl;
  final String? linkedinUrl;
  final String? websiteUrl;
  final String? whatsappNumber;
  final bool isActive;

  StaffProfileModel({
    required this.id,
    required this.name,
    required this.role,
    this.image,
    this.instagramUrl,
    this.facebookUrl,
    this.linkedinUrl,
    this.websiteUrl,
    this.whatsappNumber,
    required this.isActive,
  });

  factory StaffProfileModel.fromJson(Map<String, dynamic> json) {
    return StaffProfileModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      role: json['role'] ?? '',
      image: json['image'],
      instagramUrl: json['instagram_url'],
      facebookUrl: json['facebook_url'],
      linkedinUrl: json['linkedin_url'],
      websiteUrl: json['website_url'],
      whatsappNumber: json['whatsapp_number'],
      isActive: json['is_active'] ?? true,
    );
  }
}