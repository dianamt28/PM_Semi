import 'package:flutter/material.dart';
import 'dashboard_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final TextEditingController _codeController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _codeController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFCE4EC), // Rosa muy claro
              Color(0xFFFFF5F7), // Rosa más claro
              Colors.white,
            ],
            stops: [0.0, 0.2, 0.5],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 30),
                  
                  // Logo/Título MaternityAI en la parte superior
                  const Text(
                    'MaternityAI',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFFE87C9B),
                      letterSpacing: 0.5,
                    ),
                  ),
                  
                  const SizedBox(height: 40),
                  
                  // Título "Bienvenida" centrado
                  Center(
                    child: Column(
                      children: [
                        const Text(
                          'Bienvenida',
                          style: TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFFE87C9B),
                            letterSpacing: 1.0,
                          ),
                        ),
                        
                        const SizedBox(height: 20),
                        
                        // Texto descriptivo
                        Text(
                          'Inicia sesión para recibir información personalizada\nsobre tu progreso y el desarrollo de tu bebé',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            height: 1.6,
                            color: Colors.grey[400],
                            letterSpacing: 0.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 40),
                  
                  // Campo de Código
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Código',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[400],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _codeController,
                        decoration: InputDecoration(
                          hintText: '200412',
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 18,
                          ),
                        ),
                        style: const TextStyle(
                          fontSize: 16,
                          letterSpacing: 1.0,
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Campo de Contraseña
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Contraseña',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[400],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        decoration: InputDecoration(
                          hintText: '••••••',
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 18,
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              color: Colors.grey[400],
                            ),
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                          ),
                        ),
                        style: const TextStyle(
                          fontSize: 16,
                          letterSpacing: 2.0,
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 40),
                  
                  // Botón "Iniciar"
                  Center(
                    child: ElevatedButton(
                      onPressed: () {
                        // Navegar al dashboard
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const DashboardScreen(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFD8598A),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 70,
                          vertical: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 6,
                        shadowColor: const Color(0xFFD8598A).withOpacity(0.4),
                      ),
                      child: const Text(
                        'Iniciar',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 40),
                  
                  // Ilustración de la mujer embarazada
                  SizedBox(
                    height: 300,
                    child: Stack(
                      children: [
                        // Mujer embarazada a la derecha
                        Positioned(
                          right: -20,
                          bottom: 0,
                          child: Image.asset(
                            'assets/images/welcome.jpg',
                            height: 300,
                            fit: BoxFit.contain,
                          ),
                        ),
                        
                        // Elementos decorativos
                        Positioned(
                          left: 40,
                          top: 100,
                          child: Icon(
                            Icons.star,
                            color: Colors.amber[300],
                            size: 30,
                          ),
                        ),
                        Positioned(
                          left: 60,
                          bottom: 120,
                          child: Icon(
                            Icons.favorite,
                            color: Colors.red[400],
                            size: 28,
                          ),
                        ),
                        Positioned(
                          left: 30,
                          bottom: 60,
                          child: Icon(
                            Icons.favorite,
                            color: Colors.red[300],
                            size: 24,
                          ),
                        ),
                        Positioned(
                          left: 100,
                          top: 60,
                          child: Transform.rotate(
                            angle: 0.3,
                            child: Icon(
                              Icons.baby_changing_station,
                              color: Colors.blue[200],
                              size: 35,
                            ),
                          ),
                        ),
                        Positioned(
                          left: 80,
                          bottom: 20,
                          child: Transform.rotate(
                            angle: -0.3,
                            child: Icon(
                              Icons.child_care,
                              color: Colors.blue[300],
                              size: 35,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
