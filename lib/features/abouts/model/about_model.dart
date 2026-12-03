class AboutPageModel {
  final int? id;
  final String heading;
  final String description;
  final String buttonText;
  final String? buttonUrl;
  final String? heroImage;
  final String statsHeading;
  final String statsSubheading;
  final bool isActive;
  final List<AboutFeatureModel> features;
  final List<AboutStatModel> stats;

  AboutPageModel({
    this.id,
    this.heading = "",
    this.description = "",
    this.buttonText = "Learn More",
    this.buttonUrl,
    this.heroImage,
    this.statsHeading = "Trusted By Thousands Of Students",
    this.statsSubheading = "Learn smarter with live tests, rankings and scholarship opportunities.",
    this.isActive = true,
    this.features = const [],
    this.stats = const [],
  });

  factory AboutPageModel.fromJson(Map<String, dynamic> json) {
    return AboutPageModel(
      id: json["id"] as int?,
      heading: json["heading"] as String? ?? "",
      description: json["description"] as String? ?? "",
      buttonText: json["button_text"] as String? ?? "Learn More",
      buttonUrl: json["button_url"] as String?,
      heroImage: json["hero_image"] as String?,
      statsHeading: json["stats_heading"] as String? ?? "",
      statsSubheading: json["stats_subheading"] as String? ?? "",
      isActive: json["is_active"] as bool? ?? true,
      features: (json["features"] as List? ?? [])
          .map((e) => AboutFeatureModel.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
      stats: (json["stats"] as List? ?? [])
          .map((e) => AboutStatModel.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
    );
  }

  Map<String, dynamic> toJson({bool includeId = false}) {
    final map = <String, dynamic>{
      "heading": heading,
      "description": description,
      "button_text": buttonText,
      "button_url": buttonUrl,
      "stats_heading": statsHeading,
      "stats_subheading": statsSubheading,
      "is_active": isActive,
      "features": features.map((e) => e.toJson()).toList(),
      "stats": stats.map((e) => e.toJson()).toList(),
    };
    if (includeId && id != null) map["id"] = id;
    return map;
  }
}

class AboutFeatureModel {
  final int? id;
  final String title;
  final int sortOrder;

  AboutFeatureModel({
    this.id,
    this.title = "",
    this.sortOrder = 0,
  });

  factory AboutFeatureModel.fromJson(Map<String, dynamic> json) {
    return AboutFeatureModel(
      id: json["id"] as int?,
      title: json["title"] as String? ?? "",
      sortOrder: json["sort_order"] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "title": title,
      "sort_order": sortOrder,
    };
  }
}

class AboutStatModel {
  final int? id;
  final String iconName;
  final String value;
  final String title;
  final int sortOrder;

  AboutStatModel({
    this.id,
    this.iconName = "",
    this.value = "",
    this.title = "",
    this.sortOrder = 0,
  });

  factory AboutStatModel.fromJson(Map<String, dynamic> json) {
    return AboutStatModel(
      id: json["id"] as int?,
      iconName: json["icon_name"] as String? ?? "",
      value: json["value"] as String? ?? "",
      title: json["title"] as String? ?? "",
      sortOrder: json["sort_order"] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "icon_name": iconName,
      "value": value,
      "title": title,
      "sort_order": sortOrder,
    };
  }
}