class StaffProfile {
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
  final DateTime? createdAt;
  final DateTime? updatedAt;

  StaffProfile({
    required this.id,
    required this.name,
    required this.role,
    this.image,
    this.instagramUrl,
    this.facebookUrl,
    this.linkedinUrl,
    this.websiteUrl,
    this.whatsappNumber,
    this.isActive = true,
    this.createdAt,
    this.updatedAt,
  });

  factory StaffProfile.fromJson(Map<String, dynamic> json) {
    return StaffProfile(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      role: json['role'] ?? '',
      image: json['image'] as String?,
      instagramUrl: json['instagram_url'] as String?,
      facebookUrl: json['facebook_url'] as String?,
      linkedinUrl: json['linkedin_url'] as String?,
      websiteUrl: json['website_url'] as String?,
      whatsappNumber: json['whatsapp_number'] as String?,
      isActive: json['is_active'] ?? true,
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.tryParse(json['updated_at'])
          : null,
    );
  }
}