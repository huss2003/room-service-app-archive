import 'package:flutter/material.dart';

class VerticalSpacing extends StatelessWidget {
  final double height;

  // const VerticalSpacing({Key? key, required this.height}) : super(key: key);

  const VerticalSpacing.zero({super.key, this.height = 0});

  const VerticalSpacing.xs({super.key, this.height = 2});

  const VerticalSpacing.s({super.key, this.height = 4});

  const VerticalSpacing.n({super.key, this.height = 8});

  const VerticalSpacing.m({super.key, this.height = 16});

  const VerticalSpacing.l({super.key, this.height = 24});

  const VerticalSpacing.xl({super.key, this.height = 36});

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: height);
  }
}

class HorizontalSpacing extends StatelessWidget {
  final double width;

  // const HorizontalSpacing({Key? key, required this.width}) : super(key: key);

  const HorizontalSpacing.zero({super.key, this.width = 0});

  const HorizontalSpacing.xs({super.key, this.width = 2});

  const HorizontalSpacing.s({super.key, this.width = 4});

  const HorizontalSpacing.n({super.key, this.width = 8});

  const HorizontalSpacing.m({super.key, this.width = 16});

  const HorizontalSpacing.l({super.key, this.width = 24});

  const HorizontalSpacing.xl({super.key, this.width = 36});

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: width);
  }
}