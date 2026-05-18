class RegistrationModel {
  String name;
  String email;
  String password;
  String gender; // 'male' | 'female' | 'other'
  DateTime? birthDate;
  double experienceYears;
  bool agreeToTerms;
  bool subscribeToNewsletter;
  bool enableNotifications;
  List<String> interests;

  RegistrationModel({
    this.name = '',
    this.email = '',
    this.password = '',
    this.gender = 'male',
    this.birthDate,
    this.experienceYears = 0,
    this.agreeToTerms = false,
    this.subscribeToNewsletter = false,
    this.enableNotifications = true,
    this.interests = const [],
  });
}
