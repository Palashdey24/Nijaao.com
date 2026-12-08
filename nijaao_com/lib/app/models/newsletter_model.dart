class NewsletterSubscriberModel {
  final String id;
  final String email;
  final DateTime subscribedAt;

  const NewsletterSubscriberModel({
    required this.id,
    required this.email,
    required this.subscribedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'subscribedAt': subscribedAt.millisecondsSinceEpoch,
    };
  }
}
