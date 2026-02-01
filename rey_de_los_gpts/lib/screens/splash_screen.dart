import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'menu_screen.dart';
import '../services/storage_service.dart';
import '../models/player_stats.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToMenu();
  }

  void _navigateToMenu() async {
    await Future.delayed(const Duration(seconds: 3));
    
    if (!mounted) return;

    // Verificar si es la primera vez
    final stats = await StorageService.loadPlayerStats();
    
    if (stats.playerName == 'Jugador' && stats.totalQuestionsAnswered == 0) {
      // Primera vez - mostrar diálogo de bienvenida
      if (mounted) {
        _showWelcomeDialog();
      }
    } else {
      // Ya tiene nombre - ir al menú
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const MenuScreen()),
        );
      }
    }
  }

  void _showWelcomeDialog() {
    final TextEditingController nameController = TextEditingController();
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: Colors.white,
        title: Column(
          children: [
            const Text(
              '🎮',
              style: TextStyle(fontSize: 50),
            ),
            const SizedBox(height: 10),
            Text(
              '¡Bienvenido!',
              style: TextStyle(
                color: Colors.purple.shade800,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '¿Cómo te llamas?',
              style: TextStyle(
                color: Colors.grey.shade700,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: nameController,
              textAlign: TextAlign.center,
              maxLength: 20,
              autofocus: true,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.purple.shade800,
              ),
              decoration: InputDecoration(
                hintText: 'Tu nombre',
                hintStyle: TextStyle(color: Colors.grey.shade400),
                filled: true,
                fillColor: Colors.purple.shade50,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
              ),
            ),
          ],
        ),
        actions: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () async {
                final name = nameController.text.trim();
                if (name.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Por favor, ingresa tu nombre'),
                      backgroundColor: Colors.red,
                    ),
                  );
                  return;
                }
                
                // Guardar nombre
                final stats = await StorageService.loadPlayerStats();
                stats.playerName = name;
                await StorageService.savePlayerStats(stats);
                
                if (mounted) {
                  Navigator.pop(context);
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const MenuScreen()),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple.shade800,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: const Text(
                '¡Comenzar!',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.purple.shade900,
              Colors.blue.shade900,
              Colors.teal.shade700,
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icono principal
              Text(
                '🤖',
                style: const TextStyle(fontSize: 120),
              ).animate()
                .scale(duration: 800.ms, curve: Curves.elasticOut)
                .then()
                .shimmer(duration: 1500.ms),
              
              const SizedBox(height: 30),
              
              // Título
              Text(
                'REY DE LA INFORMÁTICA',
                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 2,
                  shadows: [
                    Shadow(
                      color: Colors.black.withOpacity(0.3),
                      offset: const Offset(2, 2),
                      blurRadius: 5,
                    ),
                  ],
                ),
              ).animate()
                .fadeIn(duration: 600.ms, delay: 200.ms)
                .slideY(begin: 0.3, end: 0),
              
              const SizedBox(height: 15),
              
              // Subtítulo
              Text(
                'Domina la Programación',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white.withOpacity(0.9),
                  letterSpacing: 1,
                ),
              ).animate()
                .fadeIn(duration: 600.ms, delay: 400.ms),
              
              const SizedBox(height: 30),
              
              // Nombres del equipo
              Text(
                'Freddy Fernandez\nLuis Ordóñez\nDavid Pérez\nJulio Sánchez',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white.withOpacity(0.7),
                  height: 1.5,
                  letterSpacing: 0.5,
                ),
              ).animate()
                .fadeIn(duration: 600.ms, delay: 600.ms),
              
              const SizedBox(height: 30),
              
              // Indicador de carga
              SizedBox(
                width: 50,
                height: 50,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    Colors.white.withOpacity(0.8),
                  ),
                  strokeWidth: 3,
                ),
              ).animate()
                .fadeIn(delay: 800.ms),
            ],
          ),
        ),
      ),
    );
  }
}
