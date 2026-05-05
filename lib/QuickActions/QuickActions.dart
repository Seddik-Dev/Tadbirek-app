import 'package:flutter/material.dart';

class QuickActions extends StatelessWidget {
  final VoidCallback? onAddExpense;
  final VoidCallback? onAddRevenue;
  final VoidCallback? onTransfer;

  const QuickActions({
    super.key,
    this.onAddExpense,
    this.onAddRevenue,
    this.onTransfer,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          Expanded(
            child: _ActionButton(
              icon: Icons.add,
              label: 'Ajouter\nDépense',
              color: Colors.green,
              backgroundColor: isDark
                  ? Colors.green.withOpacity(0.2)
                  : const Color(0xFFE8F5E9),
              onTap: onAddExpense,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _ActionButton(
              icon: Icons.arrow_upward,
              label: 'Ajouter\nRevenu',
              color: Colors.green,
              backgroundColor: isDark
                  ? Colors.green.withOpacity(0.2)
                  : const Color(0xFFE8F5E9),
              onTap: onAddRevenue,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _ActionButton(
              icon: Icons.swap_horiz,
              label: 'Transférer /\nÉpargner',
              color: Colors.orange,
              backgroundColor: isDark
                  ? Colors.orange.withOpacity(0.2)
                  : const Color(0xFFFFF3E0),
              onTap: onTransfer,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final Color backgroundColor;
  final VoidCallback? onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.backgroundColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              child: Icon(icon, color: Colors.white, size: 24),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: color,
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
