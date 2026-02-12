import 'package:flutter/material.dart';
import '../core/app_state.dart';
import '../models/user.dart';
import '../theme.dart';
import '../widgets/modern_components.dart';

class LoginScreen extends StatefulWidget {
  final Function(BuildContext, AppState) onLoginSuccess;
  final AppState appState;

  const LoginScreen({
    Key? key,
    required this.onLoginSuccess,
    required this.appState,
  }) : super(key: key);

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _isSignUp = false;
  String _selectedRole = 'buyer'; // 'buyer' ou 'seller'

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surfaceColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 40),
              // Logo moderne avec gradient
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  gradient: AppTheme.fintechGradient,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primaryColor.withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: const Icon(Icons.store, size: 60, color: Colors.white),
              ),
              const SizedBox(height: 32),
              // Titre moderne fintech
              Text('Bienvenue', style: AppTheme.getHeadingStyle(size: 32)),
              const SizedBox(height: 8),
              Text(
                _isSignUp
                    ? 'Créez votre compte professionnel'
                    : 'Connectez-vous à votre espace',
                style: AppTheme.getBodyStyle(size: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              // Formulaire moderne fintech
              ModernCard(
                padding: const EdgeInsets.all(32),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // Sélection du rôle moderne
                      Row(
                        children: [
                          Expanded(
                            child: ModernChip(
                              label: 'Acheteur',
                              color: AppTheme.primaryColor,
                              isSelected: _selectedRole == 'buyer',
                              onTap: () =>
                                  setState(() => _selectedRole = 'buyer'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ModernChip(
                              label: 'Vendeur',
                              color: AppTheme.secondaryColor,
                              isSelected: _selectedRole == 'seller',
                              onTap: () =>
                                  setState(() => _selectedRole = 'seller'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      // Champ nom (uniquement pour inscription)
                      if (_isSignUp) ...[
                        FintechTextField(
                          label: 'Nom complet',
                          hint: 'Entrez votre nom',
                          prefixIcon: Icons.person_outline,
                          controller: _nameController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Veuillez entrer votre nom';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                      ],
                      // Champ email
                      FintechTextField(
                        label: 'Email',
                        hint: 'exemple@email.com',
                        prefixIcon: Icons.email_outlined,
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez entrer votre email';
                          }
                          if (!RegExp(
                            r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                          ).hasMatch(value)) {
                            return 'Veuillez entrer un email valide';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      // Champ mot de passe
                      FintechTextField(
                        label: 'Mot de passe',
                        hint: '••••••••',
                        prefixIcon: Icons.lock_outlined,
                        suffixIcon: _obscurePassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        obscureText: _obscurePassword,
                        controller: _passwordController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez entrer votre mot de passe';
                          }
                          if (value.length < 6) {
                            return 'Le mot de passe doit contenir au moins 6 caractères';
                          }
                          return null;
                        },
                        onSuffixIconTap: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                      ),
                      const SizedBox(height: 32),
                      // Bouton moderne
                      FintechButton(
                        text: _isSignUp ? "S'inscrire" : 'Se connecter',
                        onPressed: _isLoading
                            ? null
                            : _isSignUp
                            ? _handleSignUp
                            : () {
                                print('Button pressed directly!');
                                _handleLogin();
                              },
                        isLoading: _isLoading,
                        width: double.infinity,
                        height: 56,
                        icon: _isSignUp ? Icons.person_add : Icons.login,
                      ),
                      // Test button
                      const SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: () {
                          print('Test button clicked!');
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Test button works!')),
                          );
                        },
                        child: const Text('Test Button'),
                      ),
                      const SizedBox(height: 24),
                      // Option d'inscription/connexion
                      FintechButton(
                        text: _isSignUp
                            ? 'Déjà un compte ? Se connecter'
                            : 'Pas encore de compte ? S\'inscrire',
                        onPressed: () {
                          setState(() {
                            _isSignUp = !_isSignUp;
                          });
                        },
                        isText: true,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 40),
              // Footer moderne
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: AppTheme.getCircleDecoration(
                      AppTheme.primaryColor,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text('Congo Market', style: AppTheme.getCaptionStyle()),
                  const SizedBox(width: 8),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: AppTheme.getCircleDecoration(
                      AppTheme.secondaryColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleLogin() async {
    print('=== LOGIN CLICKED ===');
    print('Email: ${_emailController.text}');
    print('Password: ${_passwordController.text}');
    print('Selected role: $_selectedRole');
    print('Form valid: ${_formKey.currentState?.validate() ?? false}');

    if (_formKey.currentState?.validate() ?? false) {
      print('Form validation passed');
      setState(() {
        _isLoading = true;
      });

      try {
        print('Attempting login...');
        // Pour la démo, on ignore le mot de passe et on utilise l'email comme nom
        final name = _emailController.text.split('@')[0];

        // Créer ou récupérer l'utilisateur avec le rôle sélectionné
        User user;
        final existingUser = await widget.appState.userService.getUserByEmail(
          _emailController.text,
        );

        if (existingUser != null) {
          print('User exists: ${existingUser.name}');
          user = existingUser;
        } else {
          print('Creating new user...');
          // Créer un nouvel utilisateur avec le rôle sélectionné
          user = await widget.appState.userService.createUser(
            email: _emailController.text,
            name: name,
            isBuyer: _selectedRole == 'buyer',
            isSeller: _selectedRole == 'seller',
          );
          print('User created: ${user.name}');
        }

        print('Login successful, navigating...');
        final appState = AppState(user: user);
        widget.onLoginSuccess(context, appState);
      } catch (e) {
        print('Login error: $e');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erreur de connexion: ${e.toString()}'),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    } else {
      print('Form validation failed');
    }
  }

  void _handleSignUp() async {
    print('=== SIGN UP CLICKED ===');
    print('Email: ${_emailController.text}');
    print('Password: ${_passwordController.text}');
    print('Selected role: $_selectedRole');
    print('Form valid: ${_formKey.currentState?.validate() ?? false}');

    if (_formKey.currentState?.validate() ?? false) {
      print('Form validation passed');
      setState(() {
        _isLoading = true;
      });

      try {
        // Utiliser le repository local pour l'inscription
        final user = await widget.appState.signUp(
          _emailController.text,
          _nameController.text,
          _selectedRole == 'buyer',
          _selectedRole == 'seller',
        );

        final appState = AppState(user: user);
        widget.onLoginSuccess(context, appState);
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erreur d\'inscription: ${e.toString()}'),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }
}
