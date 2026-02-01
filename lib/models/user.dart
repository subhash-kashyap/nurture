class User {
  final String id;
  final String email;
  final String? firstName;
  final String? lastName;
  final bool hasRelationship;
  final String? relationshipId;
  final String? partnerId;
  final Map<String, dynamic>? profileData;

  User({
    required this.id,
    required this.email,
    this.firstName,
    this.lastName,
    this.hasRelationship = false,
    this.relationshipId,
    this.partnerId,
    this.profileData,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      email: json['email'] ?? '',
      firstName: json['firstName'],
      lastName: json['lastName'],
      hasRelationship: json['hasRelationship'] ?? false,
      relationshipId: json['relationshipId'],
      partnerId: json['partnerId'],
      profileData: json['profileData'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'hasRelationship': hasRelationship,
      'relationshipId': relationshipId,
      'partnerId': partnerId,
      'profileData': profileData,
    };
  }

  String get fullName {
    if (firstName != null && lastName != null) {
      return '$firstName $lastName';
    } else if (firstName != null) {
      return firstName!;
    } else if (lastName != null) {
      return lastName!;
    }
    return email;
  }
}
