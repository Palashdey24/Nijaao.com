class ContactInquiryModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String subject;
  final String message;
  final DateTime createdAt;

  const ContactInquiryModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.subject,
    required this.message,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'subject': subject,
      'message': message,
      'createdAt': createdAt.millisecondsSinceEpoch,
    };
  }
}
