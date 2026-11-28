import 'dart:convert';
import 'dart:math';
import 'package:shared_preferences/shared_preferences.dart';
import 'site_content.dart';

/// Local UI_ONLY persistence mimicking browser localStorage keys from JS files.
class LocalPortalStore {
  LocalPortalStore._();

  static const String _studentsKey = 'allRegisteredStudents';
  static const String _currentStudentKey = 'currentLoggedInStudent';
  static const String _contactMessagesKey = 'contactMessages';

  static Future<RegistrationResult> registerStudent({
    required String name,
    required String dob,
    required String course,
    required String qualification,
    required String fatherName,
    required String motherName,
    required String phone,
    required String whatsapp,
    required String address,
    required String email,
    required String password,
    String? photoBase64,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final normalizedEmail = email.trim().toLowerCase();

    final rawList = prefs.getString(_studentsKey);
    final List<dynamic> decoded =
        rawList != null ? jsonDecode(rawList) as List<dynamic> : [];

    final exists = decoded.any((item) =>
        (item as Map<String, dynamic>)['email']?.toString().toLowerCase() ==
        normalizedEmail);

    if (exists) {
      return const RegistrationResult(
        success: false,
        message: SiteContent.admissionDuplicateEmailMsg,
      );
    }

    final rng = Random();
    final student = StudentProfile(
      name: name.trim(),
      dob: dob,
      course: course,
      qualification: qualification.trim(),
      fatherName: fatherName.trim(),
      motherName: motherName.trim(),
      phone: phone.trim(),
      whatsapp: whatsapp.trim(),
      address: address.trim(),
      email: normalizedEmail,
      password: password.trim(),
      photoBase64: photoBase64 ?? '',
      regNo: 'MHD26A${1000 + rng.nextInt(9000)}',
      admNo: 'MH2026${1000 + rng.nextInt(9000)}',
    );

    decoded.add(student.toJson());
    await prefs.setString(_studentsKey, jsonEncode(decoded));

    return const RegistrationResult(
      success: true,
      message: SiteContent.admissionSuccessMsg,
    );
  }

  static Future<bool> loginCandidate({
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final normalizedEmail = email.trim().toLowerCase();
    final rawList = prefs.getString(_studentsKey);
    if (rawList == null) return false;

    final decoded = jsonDecode(rawList) as List<dynamic>;
    for (final item in decoded) {
      final map = item as Map<String, dynamic>;
      if (map['email']?.toString().toLowerCase() == normalizedEmail &&
          map['password']?.toString() == password) {
        await prefs.setString(_currentStudentKey, jsonEncode(map));
        return true;
      }
    }
    return false;
  }

  static Future<StudentProfile?> getCurrentStudent() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_currentStudentKey);
    if (raw == null || raw.isEmpty) return null;
    try {
      return StudentProfile.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_currentStudentKey);
  }

  static Future<void> saveContactMessage({
    required String name,
    required String email,
    required String phone,
    required String message,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_contactMessagesKey);
    final List<dynamic> decoded =
        raw != null ? jsonDecode(raw) as List<dynamic> : [];

    decoded.add({
      'id': 'MSG${Random().nextInt(100000)}',
      'name': name.trim(),
      'email': email.trim(),
      'phone': phone.trim(),
      'subject': 'Website Enquiry',
      'message': message.trim(),
      'date': DateTime.now().toIso8601String(),
    });
    await prefs.setString(_contactMessagesKey, jsonEncode(decoded));
  }
}

class RegistrationResult {
  final bool success;
  final String message;

  const RegistrationResult({required this.success, required this.message});
}

class StudentProfile {
  final String name;
  final String dob;
  final String course;
  final String qualification;
  final String fatherName;
  final String motherName;
  final String phone;
  final String whatsapp;
  final String address;
  final String email;
  final String password;
  final String photoBase64;
  final String regNo;
  final String admNo;

  const StudentProfile({
    required this.name,
    required this.dob,
    required this.course,
    required this.qualification,
    required this.fatherName,
    required this.motherName,
    required this.phone,
    required this.whatsapp,
    required this.address,
    required this.email,
    required this.password,
    required this.photoBase64,
    required this.regNo,
    required this.admNo,
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        'dob': dob,
        'course': course,
        'qualification': qualification,
        'fatherName': fatherName,
        'motherName': motherName,
        'phone': phone,
        'whatsapp': whatsapp,
        'address': address,
        'email': email,
        'password': password,
        'photo': photoBase64,
        'regNo': regNo,
        'admNo': admNo,
      };

  factory StudentProfile.fromJson(Map<String, dynamic> json) => StudentProfile(
        name: (json['name'] ?? '-').toString(),
        dob: (json['dob'] ?? '-').toString(),
        course: (json['course'] ?? '-').toString(),
        qualification: (json['qualification'] ?? '-').toString(),
        fatherName: (json['fatherName'] ?? '-').toString(),
        motherName: (json['motherName'] ?? '-').toString(),
        phone: (json['phone'] ?? '-').toString(),
        whatsapp: (json['whatsapp'] ?? '-').toString(),
        address: (json['address'] ?? '-').toString(),
        email: (json['email'] ?? '-').toString(),
        password: (json['password'] ?? '').toString(),
        photoBase64: (json['photo'] ?? '').toString(),
        regNo: (json['regNo'] ?? '-').toString(),
        admNo: (json['admNo'] ?? '-').toString(),
      );
}
