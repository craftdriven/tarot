import 'dart:convert';

class UserModel {
  String? uid;
  String? name;
  String? profile = "";
  String? email;
  String? phone;
  String? gender;
  String? dob;
  String? price;
  String? experience;
  String? userType;
  String? language;
  String? location;
  bool? isBlocked;
  int? zipcode;

  UserModel({
    this.name,
    this.uid,
    this.email,
    this.profile,
    this.phone,
    this.gender,
    this.dob,
    this.price = '0',
    this.experience = '0',
    this.userType = "user",
    this.language = 'English',
    this.location = 'Pakistan',
    this.isBlocked = false,
    this.zipcode = 0,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'uid': uid,
      'email': email,
      'phone': phone,
      'profile': profile,
      'gender': gender,
      'dob': dob,
      'userType': userType,
      'price': price,
      'experience': experience,
      'language': language,
      'location': location,
      'zipcode': zipcode,
      'isBlocked': isBlocked,
    };
  }

  static UserModel initialUser = UserModel(
    dob: "",
    email: "",
    gender: "",
    name: "",
    phone: "",
    profile: "",
    uid: "",
    price: "0",
    userType: "user",
    experience: "experience",
    language: 'English',
    location: 'Pakistan',
    isBlocked: false,
    zipcode: 0,
  );

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      name: map['name'] as String?,
      uid: map['uid'] as String?,
      email: map['email'] as String?,
      phone: map['phone'] as String?,
      profile: map['profile'] as String?,
      gender: map['gender'] as String?,
      dob: map['dob'] as String?,
      userType: map['userType'] as String?,
      price: map['price'] as String?,
      language: map['language'] as String?,
      experience: map['experience'] as String?,
      location: map['location'] as String?,
      zipcode: map['zipcode'] as int?,
      isBlocked: map['isBlocked'] as bool?,
    );
  }

  String toJson() => json.encode(toMap());

  factory UserModel.fromJson(String source) =>
      UserModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
