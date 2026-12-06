import 'package:flutter/material.dart';

class VerticalSpacer extends StatelessWidget {
  const VerticalSpacer({super.key, this.val = 10});
  final double val;

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: val);
  }
}

class HorizontalSpacer extends StatelessWidget {
  const HorizontalSpacer({super.key, this.val = 10});
  final double val;

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: val);
  }
}
