class ProfileData {
  String? gender;
  int? age;
  double? weight;
  double? height;
  String? goal;
  String? activityLevel;
  String? fullName;
  String? nickname;

  ProfileData({
    this.gender,
    this.age,
    this.weight,
    this.height,
    this.goal,
    this.activityLevel,
    this.fullName,
    this.nickname,
  });

  Map<String, dynamic> toJson() {
    return {
      if (gender != null) 'gender': gender,
      if (age != null) 'age': age,
      if (weight != null) 'weight': weight,
      if (height != null) 'height': height,
      if (goal != null) 'goal': goal,
      if (activityLevel != null) 'activityLevel': activityLevel,
      if (fullName != null) 'fullName': fullName,
      if (nickname != null) 'nickname': nickname,
    };
  }
}
