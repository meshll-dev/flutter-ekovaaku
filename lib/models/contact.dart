class Contact {
  final String contactId;
  final String userId;
  final String name;
  final String? company;
  final String? position;
  final String relationshipType;
  final String personalityType;
  final String preferredTone;
  final String communicationGoal;
  final DateTime createdAt;
  final DateTime updatedAt;

  Contact({
    required this.contactId,
    required this.userId,
    required this.name,
    this.company,
    this.position,
    required this.relationshipType,
    required this.personalityType,
    required this.preferredTone,
    required this.communicationGoal,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Contact.fromJson(Map<String, dynamic> json) {
    return Contact(
      contactId: json['contact_id'] ?? json['contactId'] ?? '',
      userId: json['user_id'] ?? json['userId'] ?? '',
      name: json['name'] ?? '',
      company: json['company'],
      position: json['position'],
      relationshipType: json['relationship_type'] ?? json['relationshipType'] ?? '',
      personalityType: json['personality_type'] ?? json['personalityType'] ?? '',
      preferredTone: json['preferred_tone'] ?? json['preferredTone'] ?? '',
      communicationGoal: json['communication_goal'] ?? json['communicationGoal'] ?? '',
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'contact_id': contactId,
      'user_id': userId,
      'name': name,
      'company': company,
      'position': position,
      'relationship_type': relationshipType,
      'personality_type': personalityType,
      'preferred_tone': preferredTone,
      'communication_goal': communicationGoal,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  Contact copyWith({
    String? contactId,
    String? userId,
    String? name,
    String? company,
    String? position,
    String? relationshipType,
    String? personalityType,
    String? preferredTone,
    String? communicationGoal,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Contact(
      contactId: contactId ?? this.contactId,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      company: company ?? this.company,
      position: position ?? this.position,
      relationshipType: relationshipType ?? this.relationshipType,
      personalityType: personalityType ?? this.personalityType,
      preferredTone: preferredTone ?? this.preferredTone,
      communicationGoal: communicationGoal ?? this.communicationGoal,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
