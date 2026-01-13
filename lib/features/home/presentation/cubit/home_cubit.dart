import 'package:base_bloc/core/data/datasources/local_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final LocalStorage localStorage;
  HomeCubit(this.localStorage) : super(HomeState.initial());

  void addPoint(Offset point) {
    final updated = List<Offset?>.from(state.points)..add(point);
    emit(state.copyWith(points: updated));
  }

  void endStroke() {
    final updated = List<Offset?>.from(state.points)..add(null);
    emit(state.copyWith(points: updated));
  }

  void clearSignature() {
    emit(HomeState.initial());
  }
}
