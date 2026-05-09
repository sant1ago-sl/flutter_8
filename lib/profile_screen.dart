import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Perfil')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 56,
              backgroundColor: Color(0xFFEEF2FF),
              child: Icon(Icons.person_outline_rounded, size: 56, color: Colors.indigo),
            ),
            const SizedBox(height: 24),
            const Text('Juan Pérez', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const Text('Administrador', style: TextStyle(color: Colors.grey, fontSize: 16)),
            const SizedBox(height: 40),
            _buildProfileTile(Icons.badge_outlined, 'Nombre completo', 'Juan Pérez'),
            _buildProfileTile(Icons.calendar_today_outlined, 'Fecha de Nacimiento', '01 de Enero, 1990'),
            _buildProfileTile(Icons.email_outlined, 'Correo', 'juan.perez@example.com'),
            const SizedBox(height: 48),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.indigo),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text('Volver al Menú', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileTile(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade100)),
            child: Icon(icon, size: 20, color: Colors.indigo),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w500)),
              Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
            ],
          ),
        ],
      ),
    );
  }
}
