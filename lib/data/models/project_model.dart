import 'package:flutter/widgets.dart';

/// Represents a portfolio project card.
class ProjectModel {
  final String title;

  /// Your role on the project, e.g. "Full Stack Developer".
  final String role;

  /// What you built, one sentence each (shown as a paragraph).
  final List<String> highlights;

  /// Technologies used, most important first. The card shows the first
  /// few and lists the rest in a tooltip.
  final List<String> technologies;

  final IconData icon;

  const ProjectModel({
    required this.title,
    required this.role,
    required this.highlights,
    required this.technologies,
    required this.icon,
  });
}
