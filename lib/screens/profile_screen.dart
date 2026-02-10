import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Palette de couleurs cohérente
    final Color primaryColor = const Color(0xFF6A11CB);
    final Color secondaryColor = const Color(0xFF2575FC);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA), // Fond gris très clair
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. HEADER AVEC DÉGRADÉ ET FORME INCURVÉE
            Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                // Le fond dégradé
                ClipPath(
                  clipper: HeaderClipper(),
                  child: Container(
                    height: 260,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [primaryColor, secondaryColor],
                      ),
                    ),
                  ),
                ),

                // Titre dans l'AppBar (virtuel)
                Positioned(
                  top: 50,
                  left: 20,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                const Positioned(
                  top: 60,
                  child: Text(
                    'البروفايل', // Profile
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                // 2. AVATAR FLOTTANT (PROFIL)
                Positioned(
                  bottom: -50,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 4),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: const CircleAvatar(
                      radius: 60,
                      backgroundColor: Colors.white,
                      // Remplace par une NetworkImage si tu en as une
                      child: Icon(
                        Icons.person,
                        size: 60,
                        color: Color(0xFF6A11CB),
                      ),
                    ),
                  ),
                ),

                // Petit bouton d'édition sur l'avatar
                Positioned(
                  bottom: -45,
                  right: 130, // Ajustement selon la taille de l'écran
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: Colors.amber,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.edit,
                      size: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 60), // Espace pour l'avatar qui dépasse
            // 3. INFO UTILISATEUR
            const Text(
              'Epic User',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              'user@epic-design.com',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),

            const SizedBox(height: 25),

            // 4. BARRE DE STATISTIQUES (Optionnel mais joli)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildStatItem('Balance', '\$1,250'),
                  Container(width: 1, height: 40, color: Colors.grey[300]),
                  _buildStatItem('Orders', '12'),
                  Container(width: 1, height: 40, color: Colors.grey[300]),
                  _buildStatItem('Points', '340'),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // 5. MENU D'OPTIONS (Liste propre)
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildProfileMenuItem(
                    icon: Icons.settings_outlined,
                    title: 'الإعدادات',
                    color: Colors.blueAccent,
                  ),
                  const Divider(height: 1, indent: 60),
                  _buildProfileMenuItem(
                    icon: Icons.credit_card_outlined,
                    title: 'الدفع والبطاقات',
                    color: Colors.purpleAccent,
                  ),
                  const Divider(height: 1, indent: 60),
                  _buildProfileMenuItem(
                    icon: Icons.info_outline,
                    title: 'حول التطبيق',
                    color: Colors.orangeAccent,
                  ),
                  const Divider(height: 1, indent: 60),
                  _buildProfileMenuItem(
                    icon: Icons.logout,
                    title: 'تسجيل الخروج',
                    color: Colors.redAccent,
                    isEnd: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // Widget pour une statistique
  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: Color(0xFF6A11CB),
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(fontSize: 14, color: Colors.grey[500])),
      ],
    );
  }

  // Widget pour les éléments du menu
  Widget _buildProfileMenuItem({
    required IconData icon,
    required String title,
    required Color color,
    bool isEnd = false,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color, size: 22),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: isEnd ? Colors.redAccent : Colors.black87,
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 16,
        color: Colors.grey,
      ),
      onTap: () {},
    );
  }
}

// Classe pour couper le bas du header en courbe
class HeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height - 50);
    // Courbe de Bézier quadratique
    path.quadraticBezierTo(
      size.width / 2, // Point de contrôle (milieu bas)
      size.height, // Point le plus bas de la courbe
      size.width, // Point d'arrivée (droite)
      size.height - 50,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
