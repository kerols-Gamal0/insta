import 'package:flutter/material.dart';

class Postmodel {
  String imageProfile;
  String post;
  String title;
  String subtitle;
  IconData icons;
  bool isLike;
  Postmodel({
    required this.icons,
    required this.imageProfile,
    required this.post,
    required this.subtitle,
    required this.title,
    required this.isLike,
  });
}
