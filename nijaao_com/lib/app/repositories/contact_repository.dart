import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';
import 'package:nijaao_com/app/models/contact_model.dart';
import 'package:nijaao_com/app/services/firebase_service.dart';

class ContactRepository {
  final FirebaseFirestore? _firestore = FirebaseService.isInitialized
      ? FirebaseFirestore.instance
      : null;

  Future<bool> submitInquiry({
    required String name,
    required String email,
    required String phone,
    required String subject,
    required String message,
  }) async {
    final inquiry = ContactInquiryModel(
      id: const Uuid().v4(),
      name: name.trim(),
      email: email.trim(),
      phone: phone.trim(),
      subject: subject.trim(),
      message: message.trim(),
      createdAt: DateTime.now(),
    );

    if (_firestore != null) {
      try {
        await _firestore!.collection('contact_inquiries').add(inquiry.toMap());
        return true;
      } catch (_) {
        return false;
      }
    }
    return true;
  }
}
