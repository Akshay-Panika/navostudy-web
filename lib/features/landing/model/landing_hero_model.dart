class LandingHeroModel {
  final int? id;
  final String trustBadgeText;
  final bool showTrustBadge;
  final String heading;
  final String highlightedHeading;
  final String buttonText;
  final String? buttonUrl;
  final String? ratingText;
  final bool showRating;
  final String? heroImage;
  final bool isActive;
  final String? createdAt;
  final String? updatedAt;
  final List<HeroFeatureModel> features;
  final List<HeroSkillCardModel> skillCards;

  LandingHeroModel({
    this.id,
    this.trustBadgeText = "Trusted by 10k+ test-takers",
    this.showTrustBadge = true,
    this.heading = "",
    this.highlightedHeading = "",
    this.buttonText = "Enroll Now",
    this.buttonUrl,
    this.ratingText,
    this.showRating = true,
    this.heroImage,
    this.isActive = true,
    this.createdAt,
    this.updatedAt,
    this.features = const [],
    this.skillCards = const [],
  });

  factory LandingHeroModel.fromJson(Map<String, dynamic> json) {
    return LandingHeroModel(
      id: json["id"] as int?,
      trustBadgeText: json["trust_badge_text"] as String? ??
          "Trusted by 10k+ test-takers",
      showTrustBadge: json["show_trust_badge"] as bool? ?? true,
      heading: json["heading"] as String? ?? "",
      highlightedHeading: json["highlighted_heading"] as String? ?? "",
      buttonText: json["button_text"] as String? ?? "Enroll Now",
      buttonUrl: json["button_url"] as String?,
      ratingText: json["rating_text"] as String?,
      showRating: json["show_rating"] as bool? ?? true,
      heroImage: json["hero_image"] as String?,
      isActive: json["is_active"] as bool? ?? true,
      createdAt: json["created_at"] as String?,
      updatedAt: json["updated_at"] as String?,
      features: (json["features"] as List? ?? [])
          .map((e) => HeroFeatureModel.fromJson(
        Map<String, dynamic>.from(e),
      ))
          .toList(),
      skillCards: (json["skill_cards"] as List? ?? [])
          .map((e) => HeroSkillCardModel.fromJson(
        Map<String, dynamic>.from(e),
      ))
          .toList(),
    );
  }

  Map<String, dynamic> toJson({bool includeId = false}) {
    final map = <String, dynamic>{
      "trust_badge_text": trustBadgeText,
      "show_trust_badge": showTrustBadge,
      "heading": heading,
      "highlighted_heading": highlightedHeading,
      "button_text": buttonText,
      "button_url": buttonUrl,
      "rating_text": ratingText,
      "show_rating": showRating,
      "is_active": isActive,
      "features": features.map((e) => e.toJson()).toList(),
      "skill_cards": skillCards.map((e) => e.toJson()).toList(),
    };

    if (includeId && id != null) {
      map["id"] = id;
    }

    return map;
  }

  LandingHeroModel copyWith({
    int? id,
    String? trustBadgeText,
    bool? showTrustBadge,
    String? heading,
    String? highlightedHeading,
    String? buttonText,
    String? buttonUrl,
    String? ratingText,
    bool? showRating,
    String? heroImage,
    bool? isActive,
    String? createdAt,
    String? updatedAt,
    List<HeroFeatureModel>? features,
    List<HeroSkillCardModel>? skillCards,
  }) {
    return LandingHeroModel(
      id: id ?? this.id,
      trustBadgeText: trustBadgeText ?? this.trustBadgeText,
      showTrustBadge: showTrustBadge ?? this.showTrustBadge,
      heading: heading ?? this.heading,
      highlightedHeading: highlightedHeading ?? this.highlightedHeading,
      buttonText: buttonText ?? this.buttonText,
      buttonUrl: buttonUrl ?? this.buttonUrl,
      ratingText: ratingText ?? this.ratingText,
      showRating: showRating ?? this.showRating,
      heroImage: heroImage ?? this.heroImage,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      features: features ?? this.features,
      skillCards: skillCards ?? this.skillCards,
    );
  }
}

class HeroFeatureModel {
  final int? id;
  final int? hero;
  final String iconName;
  final String title;
  final int sortOrder;
  final bool isActive;

  HeroFeatureModel({
    this.id,
    this.hero,
    this.iconName = "",
    this.title = "",
    this.sortOrder = 0,
    this.isActive = true,
  });

  factory HeroFeatureModel.fromJson(Map<String, dynamic> json) {
    return HeroFeatureModel(
      id: json["id"] as int?,
      hero: json["hero"] as int?,
      iconName: json["icon_name"] as String? ?? "",
      title: json["title"] as String? ?? "",
      sortOrder: json["sort_order"] as int? ?? 0,
      isActive: json["is_active"] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "icon_name": iconName,
      "title": title,
      "sort_order": sortOrder,
      "is_active": isActive,
    };
  }
}

class HeroSkillCardModel {
  final int? id;
  final int? hero;
  final String title;
  final String iconName;
  final String iconBackgroundColor;
  final String iconColor;
  final String? redirectUrl;
  final int sortOrder;
  final bool isActive;

  HeroSkillCardModel({
    this.id,
    this.hero,
    this.title = "",
    this.iconName = "",
    this.iconBackgroundColor = "#EEF0FF",
    this.iconColor = "#333333",
    this.redirectUrl,
    this.sortOrder = 0,
    this.isActive = true,
  });

  factory HeroSkillCardModel.fromJson(Map<String, dynamic> json) {
    return HeroSkillCardModel(
      id: json["id"] as int?,
      hero: json["hero"] as int?,
      title: json["title"] as String? ?? "",
      iconName: json["icon_name"] as String? ?? "",
      iconBackgroundColor:
      json["icon_background_color"] as String? ?? "#EEF0FF",
      iconColor: json["icon_color"] as String? ?? "#333333",
      redirectUrl: json["redirect_url"] as String?,
      sortOrder: json["sort_order"] as int? ?? 0,
      isActive: json["is_active"] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "title": title,
      "icon_name": iconName,
      "icon_background_color": iconBackgroundColor,
      "icon_color": iconColor,
      "redirect_url": redirectUrl,
      "sort_order": sortOrder,
      "is_active": isActive,
    };
  }
}