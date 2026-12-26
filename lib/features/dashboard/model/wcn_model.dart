class WcnItemModel {
  final String icon;
  final String title;
  final String subcription;

  WcnItemModel({
    required this.icon,
    required this.title,
    required this.subcription,
  });

  factory WcnItemModel.fromJson(Map<String, dynamic> json) {
    return WcnItemModel(
      icon: json['icon']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      subcription: json['subcription']?.toString() ?? '',
    );
  }
}

class WcnModel {
  final String headline;
  final String description;
  final List<WcnItemModel> list;

  WcnModel({
    required this.headline,
    required this.description,
    required this.list,
  });

  factory WcnModel.fromJson(Map<String, dynamic> json) {
    return WcnModel(
      headline: json['headline']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      list: (json['list'] as List<dynamic>? ?? [])
          .map((e) => WcnItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}