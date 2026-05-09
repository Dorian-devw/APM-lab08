import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/wireframe_theme.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  static const List<Map<String, String>> _products = [
    {'nombre': 'Laptop Dell Inspiron', 'codigo': 'PRD-001'},
    {'nombre': 'Mouse Logitech MX', 'codigo': 'PRD-002'},
    {'nombre': 'Teclado mecánico RGB', 'codigo': 'PRD-003'},
    {'nombre': 'Monitor 24" Full HD', 'codigo': 'PRD-004'},
    {'nombre': 'Auriculares inalámbricos', 'codigo': 'PRD-005'},
    {'nombre': 'Webcam HD 1080p', 'codigo': 'PRD-006'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Listado de productos'),
        bottom: wireframeAppBarBottom(),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _products.length,
        itemBuilder: (context, index) {
          final p = _products[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Card(
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                leading: _SketchThumb(label: '${index + 1}'),
                title: Text(p['nombre']!),
                subtitle: Text('Código: ${p['codigo']}'),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Mini “placeholder” cuadrado como en wireframes.
class _SketchThumb extends StatelessWidget {
  const _SketchThumb({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 48,
      height: 48,
      child: CustomPaint(
        painter: _CrossHatchPainter(),
        child: Center(
          child: Text(
            label,
            style: GoogleFonts.patrickHand(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: WireframeColors.ink,
            ),
          ),
        ),
      ),
    );
  }
}

class _CrossHatchPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final border = Paint()
      ..color = WireframeColors.ink
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final r = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      const Radius.circular(6),
    );
    canvas.drawRRect(r, border);

    final line = Paint()
      ..color = WireframeColors.inkMuted.withValues(alpha: 0.35)
      ..strokeWidth = 1.2;
    canvas.drawLine(Offset.zero, Offset(size.width, size.height), line);
    canvas.drawLine(Offset(size.width, 0), Offset(0, size.height), line);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
