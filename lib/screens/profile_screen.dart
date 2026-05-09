import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/wireframe_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Perfil'),
        bottom: wireframeAppBarBottom(),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Usuario',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            const _ProfileRow(
              label: 'Nombre',
              value: 'Frank',
            ),
            const SizedBox(height: 14),
            const _ProfileRow(
              label: 'Apellido',
              value: 'Sinca Orozco',
            ),
            const SizedBox(height: 14),
            const _ProfileRow(
              label: 'Fecha de nacimiento',
              value: '22 de septiembre del 2002',
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileRow extends StatelessWidget {
  const _ProfileRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return WireframePanel(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '[$label]',
            style: GoogleFonts.patrickHand(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: WireframeColors.inkMuted,
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: GoogleFonts.patrickHand(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: WireframeColors.ink,
            ),
          ),
        ],
      ),
    );
  }
}
