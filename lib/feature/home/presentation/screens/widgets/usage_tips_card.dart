import 'package:flutter/material.dart';
 
class UsageTipsCard extends StatelessWidget {
  const UsageTipsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.circle,
                size: 6,
                color: Colors.white,
              ),
              SizedBox(width: 6,),
              Text(
                'You’ve used 70% of your monthly limit.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
          SizedBox(height: 16),
          Row(
            children: [
              Icon(
                Icons.circle,
                size: 6,
                color: Colors.white,
              ),
              SizedBox(width: 6,),
              Text(
                'Keep saving to avoid extra charges.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
