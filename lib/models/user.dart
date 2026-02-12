/// Modèle utilisateur avec support des rôles acheteur/vendeur
/// Un utilisateur peut cumuler les deux rôles
class User {
  final String id;
  final String email;
  final String name;
  final String? phone;
  final String? address;
  final bool isBuyer;
  final bool isSeller;
  final DateTime createdAt;
  final String? profileImageUrl;

  User({
    required this.id,
    required this.email,
    required this.name,
    this.phone,
    this.address,
    required this.isBuyer,
    required this.isSeller,
    required this.createdAt,
    this.profileImageUrl,
  });

  /// Vérifie si l'utilisateur peut acheter
  bool get canBuy => isBuyer;

  /// Vérifie si l'utilisateur peut vendre
  bool get canSell => isSeller;

  /// Créer une copie avec des modifications
  User copyWith({
    String? id,
    String? email,
    String? name,
    String? phone,
    String? address,
    bool? isBuyer,
    bool? isSeller,
    DateTime? createdAt,
    String? profileImageUrl,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      isBuyer: isBuyer ?? this.isBuyer,
      isSeller: isSeller ?? this.isSeller,
      createdAt: createdAt ?? this.createdAt,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
    );
  }

  /// Conversion vers Map pour stockage local
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'phone': phone,
      'address': address,
      'isBuyer': isBuyer,
      'isSeller': isSeller,
      'createdAt': createdAt.toIso8601String(),
      'profileImageUrl': profileImageUrl,
    };
  }

  /// Création depuis Map (pour chargement local)
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] as String,
      email: map['email'] as String,
      name: map['name'] as String,
      phone: map['phone'] as String?,
      address: map['address'] as String?,
      isBuyer: map['isBuyer'] as bool,
      isSeller: map['isSeller'] as bool,
      createdAt: DateTime.parse(map['createdAt'] as String),
      profileImageUrl: map['profileImageUrl'] as String?,
    );
  }

  @override
  String toString() {
    return 'User(id: $id, email: $email, name: $name, isBuyer: $isBuyer, isSeller: $isSeller)';
  }
}
