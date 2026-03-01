class UserProfileModel {
  final String userId;
  final String firstName; // Andrew
  final String lastName; // Ainsley
  final String? dob; // 28/01/1995
  final String? gender; // Male/Female/Other
  final String? maritalStatus; // Single/Married/Divorced/Widowed
  final String? nationality; // Select Nationality
  final String? email; //
  final String? phone; //
  final String? position; //
  final String? photoUrl;

  // ផ្នែកអាសយដ្ឋាន (Address Section)
  final String? cityProvince;
  final String? districtKhan;
  final String? communeSangkat;
  final String? village;
  final String? street;
  final String? houseNo;

  UserProfileModel({
    required this.userId,
    required this.firstName,
    required this.lastName,
    this.dob,
    this.gender,
    this.maritalStatus,
    this.nationality,
    this.email,
    this.photoUrl,
    this.cityProvince,
    this.districtKhan,
    this.communeSangkat,
    this.village,
    this.street,
    this.houseNo,
    this.phone,
    this.position,
  });

  // Convert Object to Map for sqflite
  Map<String, dynamic> toMap() {
    return {
      'user_id': userId,
      'first_name': firstName,
      'last_name': lastName,
      'dob': dob,
      'gender': gender,
      'marital_status': maritalStatus,
      'nationality': nationality,
      'email': email,
      'phone': phone,
      'position': position,
      'photo_url': photoUrl,
      'city_province': cityProvince,
      'district_khan': districtKhan,
      'commune_sangkat': communeSangkat,
      'village': village,
      'street': street,
      'house_no': houseNo,
    };
  }

  // Convert Map from sqflite to Object
  factory UserProfileModel.fromMap(Map<String, dynamic> map) {
    return UserProfileModel(
      userId: map['user_id'] ?? '',
      firstName: map['first_name'] ?? '',
      lastName: map['last_name'] ?? '',
      dob: map['dob'],
      gender: map['gender'],
      maritalStatus: map['marital_status'],
      nationality: map['nationality'],
      email: map['email'],
      phone: map['phone'],
      position: map['position'],
      photoUrl: map['photo_url'],
      cityProvince: map['city_province'],
      districtKhan: map['district_khan'],
      communeSangkat: map['commune_sangkat'],
      village: map['village'],
      street: map['street'],
      houseNo: map['house_no'],
    );
  }
}
