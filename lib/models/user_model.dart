class UserModel {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String avatarUrl;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.avatarUrl,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final int userId = json['id'] ?? 0;
    return UserModel(
      id: userId,
      name: json['name'] ?? 'Nom inconnu',
      email: json['email'] ?? 'Email non renseigné',
      phone: json['phone'] ?? 'Non disponible',
      // Génération dynamique de l'avatar à partir de l'ID
      avatarUrl: 'https://pravatar.cc',

    );
  }
}
