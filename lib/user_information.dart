class UserInformation {
  static UserInformation _instance = UserInformation._internal();

  factory UserInformation() {
    return _instance;
  }

  UserInformation._internal();

  late String id;
  late String token;
  late String userAccount;
  late String userPassword;
  late String userName;
  late String userAvatar;
  late String userProfile;
  late String userSignature;
  late int userExperience;
  late int userLevel;
  late int userRole;
  
  String get fullName => userName;
}
