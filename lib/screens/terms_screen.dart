import 'package:flutter/material.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCF5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFCF5F5),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.black87,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Título
              const Text(
                'Políticas y privacidad',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFFD8598A),
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Primer párrafo
              const Text(
                'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed vitae justo ullamcorper, dignissim est a, mattis libero. Nullam nec justo ac tortor imperdiet finibus. Praesent ac congue justo. Vivamus at lorem vel lacus suscipit feugiat. Integer et sapien nec justo aliquet feugiat. Suspendisse potenti. Morbi sodales nisl sed arcu efficitur, vitae tristique lorem laoreet. In hac habitasse platea dictumst. Sed id tincidunt placerat erat sed, malesuada mi.',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black87,
                  height: 1.6,
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Sección con icono de ojo
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: const Color(0xFFD8598A),
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.visibility_off_outlined,
                      color: Color(0xFFD8598A),
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed vitae justo ullamcorper, dignissim est a, mattis libero.',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.black87,
                            height: 1.6,
                          ),
                        ),
                        SizedBox(height: 16),
                        Text(
                          'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed vitae justo ullamcorper, dignissim est a, mattis libero.',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.black87,
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 32),
              
              // Sección con icono de imagen
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: const Color(0xFFD8598A),
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.image_outlined,
                      color: Color(0xFFD8598A),
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Text(
                      'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed vitae justo ullamcorper, dignissim est a, mattis libero. Nullam nec justo ac tortor imperdiet finibus. Praesent ac congue justo. Vivamus at lorem vel lacus suscipit feugiat. Integer et sapien nec justo aliquet feugiat. Suspendisse potenti. Morbi',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black87,
                        height: 1.6,
                      ),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
