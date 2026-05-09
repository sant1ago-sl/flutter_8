import 'package:flutter/material.dart';
import 'listview_screen.dart';
import 'registro_screen.dart';
import 'profile_screen.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menú Principal'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _buildMenuCard(
            context,
            'Mi Perfil',
            'Gestiona tu información personal',
            Icons.person_outline_rounded,
            Colors.indigo,
            const ProfileScreen(),
          ),
          _buildMenuCard(
            context,
            'Registrar Producto',
            'Agrega nuevos items al catálogo',
            Icons.add_box_outlined,
            Colors.teal,
            const RegistroScreen(),
          ),
          _buildMenuCard(
            context,
            'Listado de Productos',
            'Consulta el inventario actual',
            Icons.inventory_2_outlined,
            Colors.orange,
            const ItemsListView(),
          ),
          const SizedBox(height: 32),
          TextButton.icon(
            onPressed: () => Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false),
            icon: const Icon(Icons.logout_rounded, color: Colors.red),
            label: const Text('Cerrar Sesión', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
            style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, String title, String subtitle, IconData icon, Color color, Widget target) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(icon, color: color, size: 28),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 13, color: Colors.grey)),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => target)),
      ),
    );
  }
}
