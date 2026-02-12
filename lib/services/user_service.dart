import '../models/user.dart';
import '../repositories/repository_interface.dart';

/// Service de gestion des utilisateurs
class UserService {
  final IRepository repository;

  UserService(this.repository);

  /// Créer un nouvel utilisateur
  Future<User> createUser({
    required String email,
    required String name,
    String? phone,
    String? address,
    bool isBuyer = true,
    bool isSeller = false,
  }) async {
    // Vérifier si l'email existe déjà
    final existingUser = await repository.getUserByEmail(email);
    if (existingUser != null) {
      throw Exception('Email already exists');
    }

    final user = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      email: email,
      name: name,
      phone: phone,
      address: address,
      isBuyer: isBuyer,
      isSeller: isSeller,
      createdAt: DateTime.now(),
    );

    return await repository.createUser(user);
  }

  /// Récupérer un utilisateur par ID
  Future<User?> getUserById(String userId) async {
    return await repository.getUserById(userId);
  }

  /// Récupérer un utilisateur par email
  Future<User?> getUserByEmail(String email) async {
    return await repository.getUserByEmail(email);
  }

  /// Mettre à jour un utilisateur
  Future<User> updateUser(User user) async {
    return await repository.updateUser(user);
  }

  /// Activer le rôle vendeur pour un utilisateur
  Future<User> enableSellerRole(User user) async {
    if (user.isSeller) {
      return user;
    }

    final updatedUser = user.copyWith(isSeller: true);
    return await repository.updateUser(updatedUser);
  }
}
