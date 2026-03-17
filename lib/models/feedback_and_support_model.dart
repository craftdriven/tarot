class FeedbackAndSupportModel {
  final String type;
  final String email;
  final String phone;
  final String subject;
  final String issue;
  final String suggestion;

  FeedbackAndSupportModel({
    required this.type,
    required this.email,
    required this.phone,
    required this.subject,
    required this.issue,
    required this.suggestion,
  });

  factory FeedbackAndSupportModel.fromJson(Map<String, dynamic> json) {
    return FeedbackAndSupportModel(
      type: json['type'],
      email: json['email'],
      phone: json['phone'],
      subject: json['subject'],
      issue: json['issue'],
      suggestion: json['suggestion'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'email': email,
      'phone': phone,
      'subject': subject,
      'issue': issue,
      'suggestion': suggestion,
    };
  }
}
