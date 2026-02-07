class Event {
  final String id;
  final String title;
  final String description;
  final DateTime? date;
  final String createdBy;
  final String? category;

  Event({
    required this.id,
    required this.title,
    required this.description,
    this.date,
    required this.createdBy,
    this.category,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      date: json['date'] != null ? DateTime.parse(json['date']) : null,
      createdBy: json['created_by'],
      category: json['category'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'date': date?.toIso8601String(),
      'created_by': createdBy,
      'category': category,
    };
  }
}