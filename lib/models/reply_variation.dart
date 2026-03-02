class ReplyVariation {
  final String type;
  final String text;

  ReplyVariation({
    required this.type,
    required this.text,
  });

  factory ReplyVariation.fromJson(Map<String, dynamic> json) {
    return ReplyVariation(
      type: json['type'] ?? '',
      text: json['text'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'text': text,
    };
  }
}
