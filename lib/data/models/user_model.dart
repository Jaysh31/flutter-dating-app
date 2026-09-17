import '../../domain/entities/user_entity.dart';

/// Maps a single "result" object from https://randomuser.me/api/ into
/// our domain UserEntity. randomuser.me has no dating-app fields
/// (match %, trust %, relationship goal, etc.), so those are
/// deterministically derived from the user's id/seed so they stay
/// stable across rebuilds of the same profile instead of being random
/// every render.
class UserModel extends UserEntity {
  UserModel({
    required super.id,
    required super.fullName,
    required super.firstName,
    required super.age,
    required super.gender,
    required super.city,
    required super.state,
    required super.country,
    required super.thumbnailUrl,
    required super.largePhotoUrl,
    required super.email,
    required super.phone,
    required super.dateOfBirth,
    required super.registeredDate,
    required super.isOnline,
    required super.matchPercent,
    required super.trustPercent,
    required super.replyTimeMinutes,
    required super.heightCm,
    required super.profession,
    required super.relationshipGoal,
    required super.distanceKm,
    required super.aboutMe,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final name = json['name'] as Map<String, dynamic>? ?? {};
    final location = json['location'] as Map<String, dynamic>? ?? {};
    final picture = json['picture'] as Map<String, dynamic>? ?? {};
    final dob = json['dob'] as Map<String, dynamic>? ?? {};
    final registered = json['registered'] as Map<String, dynamic>? ?? {};
    final login = json['login'] as Map<String, dynamic>? ?? {};

    final id = (login['uuid'] as String?) ?? (json['email'] as String? ?? UniqueKey._next());
    final first = (name['first'] as String? ?? 'User').trim();
    final last = (name['last'] as String? ?? '').trim();
    final seedValue = id.hashCode;

    return UserModel(
      id: id,
      fullName: '${_capitalize(first)} ${_capitalize(last)}'.trim(),
      firstName: _capitalize(first),
      age: (dob['age'] as int?) ?? 24,
      gender: (json['gender'] as String?) ?? 'female',
      city: (location['city'] as String?) ?? 'Unknown',
      state: (location['state'] as String?) ?? '',
      country: (location['country'] as String?) ?? '',
      thumbnailUrl: (picture['medium'] as String?) ?? '',
      largePhotoUrl: (picture['large'] as String?) ?? '',
      email: (json['email'] as String?) ?? '',
      phone: (json['phone'] as String?) ?? '',
      dateOfBirth: DateTime.tryParse(dob['date'] as String? ?? '') ?? DateTime(2000),
      registeredDate: DateTime.tryParse(registered['date'] as String? ?? '') ?? DateTime(2020),
      isOnline: seedValue.isEven,
      matchPercent: 65 + (seedValue.abs() % 34), // 65-98
      trustPercent: 80 + (seedValue.abs() % 19), // 80-98
      replyTimeMinutes: 1 + (seedValue.abs() % 15), // 1-15 min
      heightCm: 150 + (seedValue.abs() % 30), // 150-179 cm
      profession: _professions[seedValue.abs() % _professions.length],
      relationshipGoal: _goals[seedValue.abs() % _goals.length],
      distanceKm: 1 + (seedValue.abs() % 20).toDouble(),
      aboutMe: _aboutLines[seedValue.abs() % _aboutLines.length],
    );
  }

  static String _capitalize(String s) =>
      s.isEmpty ? s : '${s[0].toUpperCase()}${s.substring(1).toLowerCase()}';

  static const _professions = [
    'Fashion Designer',
    'Product Designer',
    'Content Creator',
    'Software Engineer',
    'Marketing Manager',
    'Photographer',
    'Doctor',
    'Architect',
  ];

  static const _goals = [
    'Serious relationship',
    "Let's see where it goes",
    'Long-term, marriage-open',
    'Something casual',
    'New friends first',
  ];

  static const _aboutLines = [
    'Building products by day, planning my next trek by night.',
    'Coffee enthusiast, weekend hiker, always up for good conversation.',
    'Foodie exploring the city one cafe at a time.',
    'Dog parent. Bookworm. Terrible dancer, great cook.',
    'Looking for someone equally driven and equally curious.',
  ];
}

/// Fallback unique id generator in the rare case an entry has neither a
/// login.uuid nor an email in the API response.
class UniqueKey {
  static int _counter = 0;
  static String _next() => 'user_${_counter++}';
}
