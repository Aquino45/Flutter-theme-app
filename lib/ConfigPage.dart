import 'package:flutter/material.dart';
import 'package:flutter_application_1/presentation/widgets/animated_theme_switcher.dart';

class ConfigPage extends StatefulWidget {
  final bool isDark;
  final ValueChanged<bool> onToggleTheme;

  const ConfigPage({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  State<ConfigPage> createState() => _ConfigPageState();
}

class _ConfigPageState extends State<ConfigPage> {
  bool notifications = true;
  bool saveData = false;
  bool sounds = true;

  @override
  Widget build(BuildContext context) {
    // 👇 tu tema local, tal cual te lo pasaron (solo lo metemos en una var)
    final ThemeData localTheme = Theme.of(context).copyWith(
      colorScheme: const ColorScheme.light(
        primary: Color.fromARGB(255, 230, 198, 17),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color.fromARGB(255, 11, 207, 106),
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        iconTheme: IconThemeData(color: Colors.white),
        centerTitle: true,
      ),
      textTheme: TextTheme(
        bodyLarge: TextStyle(color: Colors.green[800], fontSize: 18),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color.fromARGB(255, 1, 25, 51),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
        ),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        elevation: 2,
      ),
    );

    return Theme(
      data: localTheme,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Configuración'),
          centerTitle: true,
          actions: [
            // 🔥 switch global dark/light
            Padding(
              padding: const EdgeInsets.only(right: 12.0),
              child: AnimatedThemeSwitcher(
                isDark: widget.isDark,
                onToggle: widget.onToggleTheme,
              ),
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Preferencias',
              style: localTheme.textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),

            // ⚙️ Modo oscuro/claro (además del de arriba)
            Card(
              child: SwitchListTile(
                title: const Text('Modo oscuro'),
                subtitle: const Text('Usar tema oscuro de la app'),
                value: widget.isDark,
                onChanged: widget.onToggleTheme,
                secondary: const Icon(Icons.dark_mode),
              ),
            ),
            const SizedBox(height: 12),

            // 🔔 Notificaciones
            Card(
              child: SwitchListTile(
                title: const Text('Notificaciones'),
                subtitle: const Text('Recibir alertas y avisos'),
                value: notifications,
                onChanged: (v) => setState(() => notifications = v),
                secondary: const Icon(Icons.notifications_active),
              ),
            ),
            const SizedBox(height: 12),

            // 📶 Ahorro de datos
            Card(
              child: SwitchListTile(
                title: const Text('Ahorro de datos'),
                subtitle: const Text('Reducir consumo en redes móviles'),
                value: saveData,
                onChanged: (v) => setState(() => saveData = v),
                secondary: const Icon(Icons.data_saver_on),
              ),
            ),
            const SizedBox(height: 12),

            // 🔊 Sonidos
            Card(
              child: SwitchListTile(
                title: const Text('Sonidos'),
                subtitle: const Text('Reproducir sonidos de la app'),
                value: sounds,
                onChanged: (v) => setState(() => sounds = v),
                secondary: const Icon(Icons.volume_up),
              ),
            ),
            const SizedBox(height: 24),

            // botón volver
            Center(
              child: ElevatedButton.icon(
                icon: const Icon(Icons.arrow_back),
                label: const Text('Volver'),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
