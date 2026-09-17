import 'package:equatable/equatable.dart';

/// Pure domain representation of a profile. Contains no JSON / API
/// knowledge — that lives in the data layer's UserModel.
class UserEntity extends Equatable {
  const UserEntity({
    required this.id,
    required this.fullName,
    required this.firstName,
    required this.age,
    required this.gender,
    required this.city,
    required this.state,
    required this.country,
    required this.thumbnailUrl,
    required this.largePhotoUrl,
    required this.email,
    required this.phone,
    required this.dateOfBirth,
    required this.registeredDate,
    required this.isOnline,
    required this.matchPercent,
    required this.trustPercent,
    required this.replyTimeMinutes,
    required this.heightCm,
    required this.profession,
    required this.relationshipGoal,
    required this.distanceKm,
    required this.aboutMe,
  });

  final String id;
  final String fullName;
  final String firstName;
  final int age;
  final String gender;
  final String city;
  final String state;
  final String country;
  final String thumbnailUrl;
  final String largePhotoUrl;
  final String email;
  final String phone;
  final DateTime dateOfBirth;
  final DateTime registeredDate;
  final bool isOnline;

  // Derived / display-only fields synthesized for the UI, since
  // randomuser.me has no dating-app-specific fields.
  final int matchPercent;
  final int trustPercent;
  final int replyTimeMinutes;
  final int heightCm;
  final String profession;
  final String relationshipGoal;
  final double distanceKm;
  final String aboutMe;

  String get heightDisplay {
    final totalInches = (heightCm / 2.54).round();
    final feet = totalInches ~/ 12;
    final inches = totalInches % 12;
    return '$feet\'$inches"';
  }

  @override
  List<Object?> get props => [id];
}
