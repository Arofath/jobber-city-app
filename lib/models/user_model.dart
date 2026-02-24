class UserProfileModel {
  final String userId;
  final String name;
  final String? nickname;
  final String? gender;
  final String? dob;
  final String? photoUrl;
  final String? phoneNumber;

  UserProfileModel({
    required this.userId,
    required this.name,
    this.nickname,
    this.gender,
    this.dob,
    this.photoUrl,
    this.phoneNumber,
  });

  // Convert Object to Map for sqflite
  Map<String, dynamic> toMap() {
    return {
      'user_id': userId,
      'name': name,
      'nickname': nickname,
      'gender': gender,
      'dob': dob,
      'photo_url': photoUrl,
      'phone_number': phoneNumber,
    };
  }

  // Convert Map from sqflite to Object
  factory UserProfileModel.fromMap(Map<String, dynamic> map) {
    return UserProfileModel(
      userId: map['user_id'] ?? '',
      name: map['name'] ?? 'No Name',
      nickname: map['nickname'] ?? 'No Nickname',
      gender: map['gender'] ?? 'No Gender',
      dob: map['dob'] ?? 'No DOB',
      photoUrl: map['photo_url'] ?? 'No Photo',
      phoneNumber: map['phone_number'] ?? 'No Phone Number',
    );
  }
}
