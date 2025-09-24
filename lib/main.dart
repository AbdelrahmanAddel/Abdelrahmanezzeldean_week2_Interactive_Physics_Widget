import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: const InteractivePhysicsWidget(),
    );
  }
}

class InteractivePhysicsWidget extends StatefulWidget {
  const InteractivePhysicsWidget({super.key});

  @override
  State<InteractivePhysicsWidget> createState() =>
      _InteractivePhysicsWidgetState();
}

class _InteractivePhysicsWidgetState extends State<InteractivePhysicsWidget> {
  final Map<String, bool> _success = {
    "red": false,
    "yellow": false,
    "blue": false,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (!_success["red"]!)
                  Draggable(
                    data: 'red',
                    feedback: _buildBall(Colors.red),
                    childWhenDragging: _buildBall(Colors.red.shade300),
                    child: _buildBall(Colors.red),
                  ),
                SizedBox(width: 10),
                if (!_success["yellow"]!)
                  Draggable(
                    data: 'yellow',
                    feedback: _buildBall(Colors.yellow),
                    childWhenDragging: _buildBall(Colors.yellow.shade300),
                    child: _buildBall(Colors.yellow),
                  ),
                SizedBox(width: 10),
                if (!_success["blue"]!)
                  Draggable(
                    data: 'blue',
                    feedback: _buildBall(Colors.blue),
                    childWhenDragging: _buildBall(Colors.blue.shade300),
                    child: _buildBall(Colors.blue),
                  ),
              ],
            ),
            const SizedBox(height: 100),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildTarget("red", Colors.red),
                SizedBox(width: 10),
                _buildTarget("yellow", Colors.yellow),
                SizedBox(width: 10),
                _buildTarget("blue", Colors.blue),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBall(Color color) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }

  Widget _buildTarget(String ballData, Color color) {
    return DragTarget(
      onWillAccept: (data) => data == ballData,
      onAccept: (data) {
        setState(() {
          _success[ballData] = true;
        });
      },

      builder: (context, candidateData, rejectedData) {
        final isHighlighted = candidateData.isNotEmpty;
        return Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: _success[ballData] == true ? color : color.withOpacity(0.3),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isHighlighted ? color : color.withOpacity(0.3),
              width: 3,
            ),
          ),
          child: _success[ballData] == true
              ? const Icon(Icons.check, color: Colors.white)
              : null,
        );
      },
    );
  }
}
