import 'package:flutter/material.dart';
import 'package:flutter_application_1/presentation/widgets/DefaultTextField.dart';
import 'package:flutter_application_1/presentation/widgets/animated_theme_switcher.dart';

class LoginPage extends StatelessWidget {
  final bool isDark;
  final ValueChanged<bool> onToggleTheme;

  const LoginPage({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      // fondo oscuro/claro según tema
      body: SizedBox(
        width: double.infinity,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // fondo
            Image.asset(
              "assets/images/fondito.jpeg",
              fit: BoxFit.cover,
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              // 👇 si es dark lo oscurezco más, si es light menos
              color: isDark ? Colors.black.withOpacity(0.6) : Colors.black26,
              colorBlendMode: BlendMode.darken,
            ),

            // tarjeta de vidrio adaptada al tema
            Container(
              width: MediaQuery.of(context).size.width * 0.85,
              height: MediaQuery.of(context).size.height * 0.65,
              decoration: BoxDecoration(
                // en vez de blanco fijo uso el surface con opacidad
                color: scheme.surface.withOpacity(isDark ? 0.25 : 0.35),
                borderRadius: BorderRadius.circular(25),
                border: Border.all(
                  color: Colors.white.withOpacity(0.2),
                ),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      "assets/images/default_user_profile.png",
                      width: 150,
                      height: 150,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "Bienvenido",
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: scheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "Iniciar sesión para continuar...",
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurface.withOpacity(0.7),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      child: DefaultTextfield(
                        label: 'Correo electrónico',
                        icon: Icons.mail,
                        onChanged: (text) {},
                        obscureText: false,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      child: DefaultTextfield(
                        label: "Contraseña",
                        icon: Icons.lock,
                        obscureText: true,
                        onChanged: (text) {},
                      ),
                    ),
                    const SizedBox(height: 40),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pushNamed(context, 'home');
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 50,
                          vertical: 15,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        // 👇 toma el color primario del tema
                        backgroundColor: scheme.primary,
                      ),
                      child: Text(
                        "Iniciar",
                        style: TextStyle(
                          fontSize: 18,
                          color: scheme.onPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // 🔥 switch arriba a la derecha
            Positioned(
              top: 40,
              right: 20,
              child: AnimatedThemeSwitcher(
                isDark: isDark,
                onToggle: onToggleTheme,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
