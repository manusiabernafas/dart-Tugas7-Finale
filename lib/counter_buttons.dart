import 'package:flutter/material.dart';

class CounterButtons extends StatelessWidget {
  final VoidCallback onAdd;
  final VoidCallback onSubtract;
  final VoidCallback onReset;

  const CounterButtons({
    super.key,
    required this.onAdd,
    required this.onSubtract,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Tombol Kurang - Pink Muda Pastel
        ElevatedButton.icon(
          onPressed: onSubtract,
          icon: const Icon(Icons.remove, size: 20),
          label: const Text('Kurang'),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFFCCD5), // Pink muda pastel
            foregroundColor: const Color(0xFF83324C), // Kontras teks berry gelap
            elevation: 2,
            shadowColor: const Color(0xFFFFCCD5).withOpacity(0.5),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            textStyle: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
        const SizedBox(width: 10),

        // Tombol Reset - Lembut & Elegan
        OutlinedButton.icon(
          onPressed: onReset,
          icon: const Icon(Icons.refresh, size: 20),
          label: const Text('Reset'),
          style: OutlinedButton.styleFrom(
            backgroundColor: Colors.white.withOpacity(0.9),
            foregroundColor: const Color(0xFF5C6B73),
            side: const BorderSide(
              color: Color(0xFFBDE0FE), // Border biru muda pastel
              width: 1.8,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            textStyle: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ),
        const SizedBox(width: 10),

        // Tombol Tambah - Biru Muda Pastel
        ElevatedButton.icon(
          onPressed: onAdd,
          icon: const Icon(Icons.add, size: 20),
          label: const Text('Tambah'),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFBDE0FE), // Biru muda pastel
            foregroundColor: const Color(0xFF1D4E89), // Kontras teks biru gelap
            elevation: 2,
            shadowColor: const Color(0xFFBDE0FE).withOpacity(0.5),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            textStyle: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }
}
