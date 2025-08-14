import 'package:flutter/material.dart';

class CardPhotoModel {
  final String title;
  final VoidCallback onTap;

  CardPhotoModel({
    required this.title,
    required this.onTap,
  });
}
