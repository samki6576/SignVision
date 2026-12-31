class UserModel {
  final String id;
  final String name;
  final String email;
  final int streakDays;
  final int totalXp;
  final String goal; // 'Casual', 'Daily', 'Serious'
  final String currentModuleId;
  final String? avatarUrl;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.streakDays = 1,
    this.totalXp = 50,
    this.goal = 'Daily',
    this.currentModuleId = 'mod_1',
    this.avatarUrl,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['\$id'] ?? json['id'] ?? '',
      name: json['name'] ?? 'Sign Learner',
      email: json['email'] ?? '',
      streakDays: json['streakDays'] ?? 1,
      totalXp: json['totalXp'] ?? 50,
      goal: json['goal'] ?? 'Daily',
      currentModuleId: json['currentModuleId'] ?? 'mod_1',
      avatarUrl: json['avatarUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'streakDays': streakDays,
      'totalXp': totalXp,
      'goal': goal,
      'currentModuleId': currentModuleId,
      'avatarUrl': avatarUrl,
    };
  }
}
