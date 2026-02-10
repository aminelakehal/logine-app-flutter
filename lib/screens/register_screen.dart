import 'dart:ui'; // Nécessaire pour l'effet de flou (Glassmorphism)
import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passController = TextEditingController();
  bool _hide = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passController.dispose();
    super.dispose();
  }

  void _register() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    // Palette de couleurs "Epic"
    final Color primaryColor = const Color(0xFF6A11CB);
    final Color secondaryColor = const Color(0xFF2575FC);

    return Scaffold(
      // Le body commence derrière la barre de statut pour l'immersion
      body: Stack(
        children: [
          // 1. ARRIÈRE-PLAN (Background)
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [primaryColor, secondaryColor],
              ),
            ),
          ),

          // Cercles décoratifs (pour le style)
          Positioned(
            top: -50,
            left: -50,
            child: _buildBlurCircle(200, Colors.white.withOpacity(0.1)),
          ),
          Positioned(
            bottom: 100,
            right: -30,
            child: _buildBlurCircle(150, Colors.white.withOpacity(0.15)),
          ),

          // 2. CONTENU PRINCIPAL
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Titre / Logo
                  const Icon(
                    Icons.app_registration_rounded,
                    size: 80,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Create Account', // Ou "إنشاء حساب"
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const Text(
                    'Rejoignez notre communauté',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  const SizedBox(height: 40),

                  // 3. CARTE EN VERRE (Glassmorphism Card)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                      child: Container(
                        padding: const EdgeInsets.all(25),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1), // Transparence
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.2),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 20,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            // Champ Nom
                            _buildEpicTextField(
                              controller: _nameController,
                              label: 'الاسم',
                              icon: Icons.person_outline,
                            ),
                            const SizedBox(height: 15),

                            // Champ Email
                            _buildEpicTextField(
                              controller: _emailController,
                              label: 'البريد الإلكتروني',
                              icon: Icons.email_outlined,
                              keyboardType: TextInputType.emailAddress,
                            ),
                            const SizedBox(height: 15),

                            // Champ Mot de passe
                            _buildEpicTextField(
                              controller: _passController,
                              label: 'كلمة المرور',
                              icon: Icons.lock_outline,
                              isPassword: true,
                              hidePassword: _hide,
                              onToggleVis: () => setState(() => _hide = !_hide),
                            ),
                            const SizedBox(height: 25),

                            // Bouton d'action
                            GestureDetector(
                              onTap: _register,
                              child: Container(
                                width: double.infinity,
                                height: 55,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.white,
                                      Colors.white.withOpacity(0.8),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: BorderRadius.circular(15),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.2),
                                      offset: const Offset(0, 4),
                                      blurRadius: 10,
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: Text(
                                    'إنشاء حساب',
                                    style: TextStyle(
                                      color: primaryColor,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Lien Retour
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text(
                          'لديك حساب بالفعل؟ ',
                          style: TextStyle(color: Colors.white70),
                        ),
                        Text(
                          'تسجيل الدخول',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget helper pour les cercles de fond
  Widget _buildBlurCircle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }

  // Widget helper pour les champs de texte "Epic"
  Widget _buildEpicTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool isPassword = false,
    bool? hidePassword,
    VoidCallback? onToggleVis,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2), // Fond semi-transparent
        borderRadius: BorderRadius.circular(15),
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword ? (hidePassword ?? true) : false,
        keyboardType: keyboardType,
        style: const TextStyle(color: Colors.white), // Texte blanc
        cursorColor: Colors.white,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.white70),
          suffixIcon: isPassword
              ? IconButton(
                  icon: Icon(
                    hidePassword!
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    color: Colors.white70,
                  ),
                  onPressed: onToggleVis,
                )
              : null,
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white70),
          border: InputBorder.none, // Suppression des bordures par défaut
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 16,
          ),
        ),
      ),
    );
  }
}
