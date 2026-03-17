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

  final String? companyName;
  final String? aboutCompany;
  final String? website;
  final String? telegram;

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
    this.companyName,
    this.aboutCompany,
    this.website,
    this.telegram,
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
      'company_name': companyName,
      'about_company': aboutCompany,
      'website': website,
      'telegram': telegram,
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
      companyName: map['company_name'],
      aboutCompany: map['about_company'],
      website: map['website'],
      telegram: map['telegram'],
      cityProvince: map['city_province'],
      districtKhan: map['district_khan'],
      communeSangkat: map['commune_sangkat'],
      village: map['village'],
      street: map['street'],
      houseNo: map['house_no'],
    );
  }

  UserProfileModel copyWith({
    String? userId,
    String? firstName,
    String? lastName,
    String? email,
    String? phone,
    String? position,
    String? photoUrl,
    String? companyName,
    String? aboutCompany,
    String? website,
    String? telegram,
    String? dob,
    String? gender,
    String? maritalStatus,
    String? nationality,
    String? cityProvince,
    String? districtKhan,
    String? communeSangkat,
    String? village,
    String? street,
    String? houseNo,
  }) {
    return UserProfileModel(
      userId: userId ?? this.userId,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      position: position ?? this.position,
      photoUrl: photoUrl ?? this.photoUrl,
      companyName: companyName ?? this.companyName,
      aboutCompany: aboutCompany ?? this.aboutCompany,
      website: website ?? this.website,
      telegram: telegram ?? this.telegram,
      dob: dob ?? this.dob,
      gender: gender ?? this.gender,
      maritalStatus: maritalStatus ?? this.maritalStatus,
      nationality: nationality ?? this.nationality,
      cityProvince: cityProvince ?? this.cityProvince,
      districtKhan: districtKhan ?? this.districtKhan,
      communeSangkat: communeSangkat ?? this.communeSangkat,
      village: village ?? this.village,
      street: street ?? this.street,
      houseNo: houseNo ?? this.houseNo,
    );
  }
}
