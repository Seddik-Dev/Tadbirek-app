import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class Statisatique extends StatelessWidget {
  final VoidCallback? onViewAll;

  const Statisatique({
    super.key,
    this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Statistiques',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(
                  onPressed: onViewAll,
                  child: const Row(
                    children: [
                      Text('Voir tout'),
                      Icon(Icons.chevron_right, size: 20),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: _ExpenseByCategoryCard(isDark: isDark),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _WeeklyExpensesCard(isDark: isDark),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ExpenseByCategoryCard extends StatelessWidget {
  final bool isDark;

  const _ExpenseByCategoryCard({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E293B) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Dépenses par catégorie',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 100,
            child: PieChart(
              PieChartData(
                sections: [
                  PieChartSectionData(
                    value: 35,
                    title: '',
                    color: const Color(0xFF10B981),
                    radius: 50,
                  ),
                  PieChartSectionData(
                    value: 25,
                    title: '',
                    color: const Color(0xFF3B82F6),
                    radius: 50,
                  ),
                  PieChartSectionData(
                    value: 20,
                    title: '',
                    color: const Color(0xFFF59E0B),
                    radius: 50,
                  ),
                  PieChartSectionData(
                    value: 10,
                    title: '',
                    color: const Color(0xFFEF4444),
                    radius: 50,
                  ),
                  PieChartSectionData(
                    value: 10,
                    title: '',
                    color: const Color(0xFF8B5CF6),
                    radius: 50,
                  ),
                ],
                sectionsSpace: 2,
                centerSpaceRadius: 30,
                startDegreeOffset: 90,
              ),
            ),
          ),
          const SizedBox(height: 12),
          _buildLegendItem('Alimentation', '35%', const Color(0xFF10B981)),
          _buildLegendItem('Transport', '25%', const Color(0xFF3B82F6)),
          _buildLegendItem('Factures', '20%', const Color(0xFFF59E0B)),
          _buildLegendItem('Shopping', '10%', const Color(0xFFEF4444)),
          _buildLegendItem('Autres', '10%', const Color(0xFF8B5CF6)),
        ],
      ),
    );
  }

  Widget _buildLegendItem(String label, String percentage, Color color) {
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: Colors.grey),
          ),
          const Spacer(),
          Text(
            percentage,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _WeeklyExpensesCard extends StatelessWidget {
  final bool isDark;

  const _WeeklyExpensesCard({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E293B) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Dépenses cette semaine',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          const Align(
            alignment: Alignment.centerRight,
            child: Text(
              '1 850 DH',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: 400,
                barTouchData: BarTouchData(enabled: false),
                titlesData: FlTitlesData(
                  show: true,
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        const days = ['Lun', 'Mar', 'Mer', 'Jeu', 'Ven', 'Sam', 'Dim'];
                        return Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            days[value.toInt()],
                            style: const TextStyle(fontSize: 10),
                          ),
                        );
                      },
                    ),
                  ),
                  leftTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),
                gridData: const FlGridData(show: false),
                borderData: FlBorderData(show: false),
                barGroups: [
                  BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 250, color: Colors.green, width: 12, borderRadius: const BorderRadius.only(topLeft: Radius.circular(6), topRight: Radius.circular(6)))]),
                  BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 180, color: Colors.green, width: 12, borderRadius: const BorderRadius.only(topLeft: Radius.circular(6), topRight: Radius.circular(6)))]),
                  BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 300, color: Colors.green, width: 12, borderRadius: const BorderRadius.only(topLeft: Radius.circular(6), topRight: Radius.circular(6)))]),
                  BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 220, color: Colors.green, width: 12, borderRadius: const BorderRadius.only(topLeft: Radius.circular(6), topRight: Radius.circular(6)))]),
                  BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 350, color: Colors.green, width: 12, borderRadius: const BorderRadius.only(topLeft: Radius.circular(6), topRight: Radius.circular(6)))]),
                  BarChartGroupData(x: 5, barRods: [BarChartRodData(toY: 280, color: Colors.green, width: 12, borderRadius: const BorderRadius.only(topLeft: Radius.circular(6), topRight: Radius.circular(6)))]),
                  BarChartGroupData(x: 6, barRods: [BarChartRodData(toY: 150, color: Colors.green, width: 12, borderRadius: const BorderRadius.only(topLeft: Radius.circular(6), topRight: Radius.circular(6)))]),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}