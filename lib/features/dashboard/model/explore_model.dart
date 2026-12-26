class ExploreModel {
  final int? id;
  final String title;
  final String description;
  final List<ExploreTabModel> list;

  const ExploreModel({
    this.id,
    required this.title,
    required this.description,
    this.list = const [],
  });

  factory ExploreModel.fromJson(Map<String, dynamic> json) {
    return ExploreModel(
      id: json['id'] is int
          ? json['id']
          : int.tryParse(json['id']?.toString() ?? ''),

      title: json['title']?.toString() ?? '',

      description: json['description']?.toString() ?? '',

      list: (json['list'] as List? ?? [])
          .whereType<Map>()
          .map(
            (item) => ExploreTabModel.fromJson(
          Map<String, dynamic>.from(item),
        ),
      )
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'list': list.map((item) => item.toJson()).toList(),
    };
  }
}


class ExploreTabModel {
  final int? id;
  final String? icon;
  final String title;
  final String description;

  // Complete original Markdown string
  final String script;

  final String? actionButton;

  const ExploreTabModel({
    this.id,
    this.icon,
    required this.title,
    required this.description,
    this.script = '',
    this.actionButton,
  });

  factory ExploreTabModel.fromJson(Map<String, dynamic> json) {

    final dynamic originalScript = json['script'];

    return ExploreTabModel(
      id: json['id'] is int
          ? json['id']
          : int.tryParse(json['id']?.toString() ?? ''),

      icon: json['icon']?.toString(),

      title: json['title']?.toString() ?? '',

      description: json['description']?.toString() ?? '',

      // Do not split, trim or convert Markdown into a list
      script: originalScript is String
          ? originalScript
          : originalScript?.toString() ?? '',

      actionButton: json['action_button']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'icon': icon,
      'title': title,
      'description': description,
      'script': script,
      'action_button': actionButton,
    };
  }
}