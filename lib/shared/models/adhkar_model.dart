class AdhkarCategory {
  final String category;
  final List<AdhkarItem> items;

  AdhkarCategory({required this.category, required this.items});

  factory AdhkarCategory.fromJson(Map<String, dynamic> json) {
    var list = json['array'] as List? ?? [];
    List<AdhkarItem> adhkarItems = list.map((i) => AdhkarItem.fromJson(i)).toList();
    return AdhkarCategory(
      category: json['category'] ?? '',
      items: adhkarItems,
    );
  }
}

class AdhkarItem {
  final String text;
  final int count;
  final String description;

  AdhkarItem({required this.text, required this.count, required this.description});

  factory AdhkarItem.fromJson(Map<String, dynamic> json) {
    return AdhkarItem(
      text: json['text'] ?? '',
      count: json['count'] ?? 1,
      description: json['description'] ?? '',
    );
  }
}
