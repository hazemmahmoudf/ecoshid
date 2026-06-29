import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../constants/data_constants.dart';

class UsageTipsCard extends StatelessWidget {
  final List<String> tips;
  final UsageStatus status;

  const UsageTipsCard({
    super.key,
    required this.tips,
    required this.status,
  });

  Color get _color {
    switch (status) {
      case UsageStatus.excellent:
        return AppColors.primaryColor;

      case UsageStatus.normal:
        return const Color(0xFF7DD3FC);

      case UsageStatus.warning:
        return const Color(0xFFFACC15);

      case UsageStatus.danger:
        return const Color(0xFFFB7185);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: tips
            .map(
              (tip) => _TipRow(
            text: tip,
            color: _color,
          ),
        )
            .toList(),
      ),
    );
  }
}

class _TipRow extends StatelessWidget {
  final String text;
  final Color color;

  const _TipRow({
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.bodySmall?.copyWith(
      color: AppColors.primaryTextColor,
      height: 1.4,
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            Icons.circle,
            color: color,
            size: 9,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: textStyle,
            ),
          ),
        ],
      ),
    );
  }
}