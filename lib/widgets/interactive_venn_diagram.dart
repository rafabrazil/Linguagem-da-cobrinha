import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:ui';

class InteractiveVennDiagram extends StatefulWidget {
  final Function(Map<String, String> answers) onAnswerChanged;

  const InteractiveVennDiagram({super.key, required this.onAnswerChanged});

  @override
  State<InteractiveVennDiagram> createState() => InteractiveVennDiagramState();
}

class InteractiveVennDiagramState extends State<InteractiveVennDiagram> {
  final _onlyAController = TextEditingController();
  final _onlyBController = TextEditingController();
  final _bothController = TextEditingController();
  final _noneController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _onlyAController.addListener(_updateAnswers);
    _onlyBController.addListener(_updateAnswers);
    _bothController.addListener(_updateAnswers);
    _noneController.addListener(_updateAnswers);
  }

  void _updateAnswers() {
    widget.onAnswerChanged({
      'onlyA': _onlyAController.text,
      'onlyB': _onlyBController.text,
      'both': _bothController.text,
      'none': _noneController.text,
    });
  }

  @override
  void dispose() {
    _onlyAController.dispose();
    _onlyBController.dispose();
    _bothController.dispose();
    _noneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 220,
          child: CustomPaint(
            painter: VennDiagramPainter(),
            child: Stack(
              children: [
                // Input for A only
                _buildTextField(_onlyAController, 0.25, 0.5),
                // Input for B only
                _buildTextField(_onlyBController, 0.75, 0.5),
                // Input for Both
                _buildTextField(_bothController, 0.5, 0.5),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Nenhum: ", style: TextStyle(fontSize: 16)),
            SizedBox(
              width: 80,
              height: 50,
              child: _buildTextField(_noneController, 0, 0, isBox: true),
            ),
          ],
        )
      ],
    );
  }

  Widget _buildTextField(TextEditingController controller, double alignX, double alignY, {bool isBox = false}) {
    Widget textField = SizedBox(
      width: 60,
      height: 40,
      child: TextField(
        controller: controller,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(
          border: isBox ? const OutlineInputBorder() : InputBorder.none,
          contentPadding: EdgeInsets.zero,
        ),
      ),
    );

    if (isBox) return textField;

    return Align(
      alignment: Alignment(lerpDouble(-1, 1, alignX)!, lerpDouble(-1, 1, alignY)!),
      child: textField,
    );
  }
}

class VennDiagramPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paintA = Paint()
      ..color = Colors.blue.withAlpha(102) // Replaced withOpacity with withAlpha
      ..style = PaintingStyle.fill;
    final paintB = Paint()
      ..color = Colors.red.withAlpha(102) // Replaced withOpacity with withAlpha
      ..style = PaintingStyle.fill;

    final centerA = Offset(size.width * 0.35, size.height / 2);
    final centerB = Offset(size.width * 0.65, size.height / 2);
    final radius = size.width * 0.28;

    canvas.drawCircle(centerA, radius, paintA);
    canvas.drawCircle(centerB, radius, paintB);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
