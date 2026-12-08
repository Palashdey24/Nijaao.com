import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';
import 'package:nijaao_com/app/models/newsletter_model.dart';
import 'package:nijaao_com/app/services/firebase_service.dart';

class NewsletterRepository {
  final FirebaseFirestore? _firestore = FirebaseService.isInitialized
      ? FirebaseFirestore.instance
      : null;

  Future<bool> subscribeEmail(String email) async {
    final subscriber = NewsletterSubscriberModel(
      id: const Uuid().v4(),
      email: email.trim(),
      subscribedAt: DateTime.now(),
    );

    if (_firestore != null) {
      try {
        await _firestore!.collection('newsletter_subscribers').add(subscriber.toMap());
        return true;
      } catch (_) {
        return false;
      }
    }
    return true;
  }
}
