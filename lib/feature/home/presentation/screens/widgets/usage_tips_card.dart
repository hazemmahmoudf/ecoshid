import 'package:flutter/material.dart';

class UsageTipsCard extends StatelessWidget {
  final List<String> tips;

  const UsageTipsCard({super.key, required this.tips});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: tips.map((tip) => _TipRow(text: tip)).toList(),
      ),
    );
  }
}

class _TipRow extends StatelessWidget {
  final String text;

  const _TipRow({required this.text});

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.labelMedium!.copyWith(
      fontSize: 14,
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Text(
            '•',
            style: style.copyWith(
              fontSize: (style.fontSize ?? 12),
              height: style.height ?? 1.2,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 6),
          Expanded(child: Text(text, style: style,
          ),)
        ],
      ),
    );
  }
}
