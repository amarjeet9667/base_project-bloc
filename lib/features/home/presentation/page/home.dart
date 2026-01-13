import 'package:base_bloc/features/home/presentation/widget/signature_painter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Signature'),
        actions: [
          IconButton(
            icon: const Icon(Icons.clear),
            onPressed: () {
              context
                  .read<HomeCubit>()
                  .clearSignature(); // 
            },
          ),
        ],
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          return GestureDetector(
            onPanUpdate: (details) {
              final box = context.findRenderObject() as RenderBox;
              context.read<HomeCubit>().addPoint(
                box.globalToLocal(details.globalPosition),
              );
            },
            onPanEnd: (_) {
              context.read<HomeCubit>().endStroke();
            },
            child: CustomPaint(
              painter: SignaturePainter(state.points),
              size: Size.infinite,
            ),
          );
        },
      ),
    );
  }
}
