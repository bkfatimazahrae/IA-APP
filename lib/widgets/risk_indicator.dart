import 'package:flutter/material.dart';

class RiskIndicator extends StatelessWidget {
  final double riskScore;
  final String recommendation;

  const RiskIndicator({
    super.key,
    required this.riskScore,
    required this.recommendation,
  });

  Color _getRiskColor() {
    if (riskScore < 20) return Colors.green;
    if (riskScore < 40) return Colors.blue;
    if (riskScore < 60) return Colors.orange;
    if (riskScore < 80) return Colors.deepOrange;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    final color = _getRiskColor();

    return Card(
      color: color.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.warning_rounded, color: color),
                const SizedBox(width: 8),
                const Text(
                  'AI Risk Assessment',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            LinearProgressIndicator(
              value: riskScore / 100,
              backgroundColor: Colors.grey[300],
              valueColor: AlwaysStoppedAnimation(color),
              minHeight: 8,
            ),
            const SizedBox(height: 8),
            Text(
              'Risk Score: ${riskScore.toStringAsFixed(1)}/100',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              recommendation,
              style: const TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
