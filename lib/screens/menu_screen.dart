import 'package:flutter/material.dart';

import '../theme/wireframe_theme.dart';
import 'logout_screen.dart';
import 'product_list_screen.dart';
import 'profile_screen.dart';
import 'register_product_screen.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menú principal'),
        bottom: wireframeAppBarBottom(),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Elegir una opción',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          WireframeMenuRow(
            icon: Icons.add_box_outlined,
            title: 'Registrar producto',
            subtitle: 'Formulario prototipo',
            onTap: () {
              Navigator.push<void>(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => const RegisterProductScreen(),
                ),
              );
            },
          ),
          WireframeMenuRow(
            icon: Icons.inventory_2_outlined,
            title: 'Listado de productos',
            subtitle: 'Visualización de ejemplo',
            onTap: () {
              Navigator.push<void>(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => const ProductListScreen(),
                ),
              );
            },
          ),
          WireframeMenuRow(
            icon: Icons.person_outline,
            title: 'Perfil',
            subtitle: 'Datos del usuario',
            onTap: () {
              Navigator.push<void>(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => const ProfileScreen(),
                ),
              );
            },
          ),
          WireframeMenuRow(
            icon: Icons.logout,
            title: 'Cerrar sesión',
            subtitle: 'Volver al login',
            onTap: () {
              Navigator.push<void>(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => const LogoutScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
