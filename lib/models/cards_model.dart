import 'dart:convert';

class CardsModel {
  int? id;
  String? title;
  String? url;
  String? description;
  String? timestamp;

  CardsModel({
    this.title,
    this.id,
    this.url,
    this.description,
    this.timestamp,
  });

  factory CardsModel.empty() {
    return CardsModel(
      title: '',
      id: null,
      url: '',
      description: '',
      timestamp: '',
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'title': title,
      'uid': id,
      'description': description,
      'url': url,
      'Timestamp': timestamp,
    };
  }

  factory CardsModel.fromMap(Map<String, dynamic> map) {
    return CardsModel(
      title: map['title'] as String?,
      id: map['id'] as int?,
      description: map['description'] as String?,
      url: map['url'] as String?,
      timestamp: map['Timestamp'] as String?,
    );
  }

  String toJson() => json.encode(toMap());

  factory CardsModel.fromJson(String source) =>
      CardsModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
