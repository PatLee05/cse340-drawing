import 'package:drawing_with_undo/models/draw_actions/draw_actions.dart';
import 'package:drawing_with_undo/models/tools.dart';
import 'package:drawing_with_undo/providers/drawing_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'drawing_painter.dart';

class DrawArea extends StatelessWidget {
  const DrawArea({super.key, required this.width, required this.height});

  final double width, height;

  @override
  Widget build(BuildContext context) {
    return Consumer<DrawingProvider>(
      builder: (context, drawingProvider, unchangingChild) {
        return CustomPaint(
          size: Size(width, height),
          painter: DrawingPainter(drawingProvider),
          child: GestureDetector(
              onPanStart: (details) => _panStart(details, drawingProvider),
              onPanUpdate: (details) => _panUpdate(details, drawingProvider),
              onPanEnd: (details) => _panEnd(details, drawingProvider),
              child: Container(
                  width: width,
                  height: height,
                  color: Colors.transparent,
                  child: unchangingChild)),
        );
      },
    );
  }

  //   Your implementation should explicitly handle *at least* all
  //   of the possible values of the Tool enum. (You can add more tools if you want).
  void _panStart(DragStartDetails details, DrawingProvider drawingProvider) {
    final currentTool = drawingProvider.toolSelected;

    switch (currentTool) {
      case Tools.none:
        drawingProvider.pendingAction = NullAction();
        break;
      // since it is drawing a straight line across two points,
      // we only need the coordinates of the two points
      // the color is already selected and in the provider
      case Tools.line:
        drawingProvider.pendingAction = LineAction(
          details.localPosition,
          details.localPosition,
          drawingProvider.colorSelected,
        );
        break;
      // since it is an oval, we can use the same logic as Line
      // it creates an oval shape between two points
      case Tools.oval:
        drawingProvider.pendingAction = OvalAction(
          details.localPosition,
          details.localPosition,
          drawingProvider.colorSelected,
        );
        break;
      // since stroke can be for any purposes, there is not a singular shape to stroke
      // we will use all of the coordinates to create a single stroke
      case Tools.stroke:
        drawingProvider.pendingAction = StrokeAction(
          [details.localPosition],
          drawingProvider.colorSelected,
        );
        break;
      default:
        throw UnimplementedError('Tool not implemented: $currentTool');
    }
  }

  //   Your implementation should explicitly handle *at least* all
  //   of the possible values of the Tool enum. (You can add more tools if you want).
  void _panUpdate(DragUpdateDetails details, DrawingProvider drawingProvider) {
    final currentTool = drawingProvider.toolSelected;

    switch (currentTool) {
      case Tools.none:
        break;
      case Tools.line:
        final pendingAction = drawingProvider.pendingAction as LineAction;
        drawingProvider.pendingAction = LineAction(
          pendingAction.point1,             
          details.localPosition,
          pendingAction.color,
        );
        break;
      case Tools.oval:
        final pendingAction = drawingProvider.pendingAction as OvalAction;
        drawingProvider.pendingAction = OvalAction(
          pendingAction.point1,             
          details.localPosition,
          pendingAction.color,
        );
        break;
      // case Tools.stroke:
      //   final pendingAction = drawingProvider.pendingAction as StrokeAction;
      //   drawingProvider.pendingAction = StrokeAction(
      //     pendingAction.points.add(details.localPosition);
      //     drawingProvider.pendingAction = StrokeAction(
      //       pendingAction.points,
      //       pendingAction.color,
      //     );
      //   );
      //  break;
      default:
        throw UnimplementedError('Tool not implemented: $currentTool');
    }
  }

  // this just lets the provider know that the gesture has ended
  void _panEnd(DragEndDetails details, DrawingProvider drawingProvider) {
    final pendingAction = drawingProvider.pendingAction;

    drawingProvider.add(pendingAction);

    drawingProvider.pendingAction = NullAction();
  }
}
