import 'package:flutter/material.dart';

class ExpandableTileItem {
  final String label;
  
  final String iconRight;

  final bool isToggle;

  final bool isLogOut;

  final String? iconLeft;

  final bool toggleValue;

  final VoidCallback? onTap;

  final ValueChanged<bool>? onToggle;

  const ExpandableTileItem({
    required this.label,
    required this.iconRight,
    this.isToggle = false,
    this.iconLeft,
    this.toggleValue = false,
    this.onTap,
    this.onToggle,
    this.isLogOut = false,
  });
}
