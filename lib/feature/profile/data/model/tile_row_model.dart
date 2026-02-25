import 'package:flutter/material.dart';

enum TileActionType { navigation, toggle, expand, dialog }

class TileRowModel {
  final String label;
  final String iconRight;
  final bool isToggle;
  final bool isLogOut;
  final String? iconLeft;
  final bool toggleValue;
  final VoidCallback? onTap;
  final ValueChanged<bool>? onToggle;
  final TileActionType actionType;
  final List<Widget>? expandContent; 

  const TileRowModel({
    required this.label,
    required this.iconRight,
    this.isToggle = false,
    this.iconLeft,
    this.toggleValue = false,
    this.onTap,
    this.onToggle,
    this.isLogOut = false,
    this.actionType = TileActionType.navigation,
    this.expandContent,
  });
}
