import 'package:flutter/material.dart';

class TeamDriver {
  const TeamDriver({
    required this.firstName,
    required this.lastName,
    required this.number,
    required this.country,
    required this.flag,
    required this.dateOfBirth,
    required this.podiums,
    required this.wins,
    required this.poles,
    required this.points,
    required this.championships,
    required this.bio,
    required this.accent,
    required this.imageAsset,
    this.initials,
  });

  final String firstName;
  final String lastName;
  final int number;
  final String country;
  final String flag;
  final String dateOfBirth;
  final int podiums;
  final int wins;
  final int poles;
  final double points;
  final int championships;
  final String bio;
  final Color accent;
  final String imageAsset;
  final String? initials;

  String get fullName => '$firstName $lastName';
  String get displayInitials =>
      initials ?? '${firstName[0]}${lastName[0]}'.toUpperCase();
}
