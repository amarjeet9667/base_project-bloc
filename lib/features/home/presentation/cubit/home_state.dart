import 'package:flutter/material.dart';

class HomeState {
  final List<Offset?> points;

  const HomeState({required this.points});

  factory HomeState.initial() {
    return const HomeState(points: []);
  }

  HomeState copyWith({List<Offset?>? points}) {
    return HomeState(points: points ?? this.points);
  }
}
