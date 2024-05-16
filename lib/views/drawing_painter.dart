import 'package:drawing_with_undo/models/draw_actions/draw_actions.dart';
import 'package:drawing_with_undo/models/drawing.dart';
import 'package:drawing_with_undo/providers/drawing_provider.dart';
import 'package:flutter/material.dart';

class DrawingPainter extends CustomPainter {
  final Drawing _drawing;
  final DrawingProvider _provider;

  DrawingPainter(DrawingProvider provider) : _drawing = provider.drawing, _provider = provider;

  // this method paints the drawing on the canvas
  // it can paint or also delete the current drawing
  // we added a line in the code so that the users will be able to see what they are drawing
  @override
  void paint(Canvas canvas, Size size) {
    final Rect rect = Offset.zero & size;
    canvas.clipRect(rect); // make sure we don't scribble outside the lines.

    final erasePaint = Paint()..blendMode = BlendMode.clear;
    canvas.drawRect(rect, erasePaint);

    for (final action in _provider.drawing.drawActions){
      _paintAction(canvas, action, size);
    }

    _paintAction(canvas, _provider.pendingAction, size);
  }

  //   Your implementation should handle all of the subclasses of DrawAction 
  //   that are defined in models/draw_actions/actions.
  //   TextAction, however, is optional.  

  // this method handles the behaviors of all the DrawAction subclasses
  void _paintAction(Canvas canvas, DrawAction action, Size size){
    final Rect rect = Offset.zero & size;
    final erasePaint = Paint()..blendMode = BlendMode.clear;

    // since they are many subclasses, we will use a switch
    switch (action) {
        case NullAction _:
          break;
        case ClearAction _:
          canvas.drawRect(rect, erasePaint);
          break;
        // if the tool is a line tool, it takes 2 coordinate points and draw a line connecting them
        case LineAction lineAction:
          final paint = Paint()
          ..color = lineAction.color
          ..strokeWidth = 2;
          canvas.drawLine(lineAction.point1, lineAction.point2, paint);
          break;
        // if the tool is an oval tool, it draws an oval using the drawOval package from flutter
        case OvalAction ovalAction:
          final paint = Paint()
            ..color = ovalAction.color
            ..strokeWidth = 2;
          canvas.drawOval(
            Rect.fromPoints(ovalAction.point1, ovalAction.point2), paint,
          );
          break;
        // if it is a stroke tool, it uses something similar to the line tool
        // but it does it with subsequent coordinate points
        // so basically like multiple short lines connecting two points, creating a random stroke
        case StrokeAction strokeAction:
          final paint = Paint()
            ..color = strokeAction.color
            ..strokeWidth = 2; 
          for (int i = 0; i < strokeAction.points.length - 1; i++) {
            canvas.drawLine(
              strokeAction.points[i],
              strokeAction.points[i + 1],
              paint,
            );
          }
          break;
        default:
          throw UnimplementedError('Action not implemented: $action'); 
      }
  }

  // TODO(required): In your own words, in the README, explain what the
  //   covariant keyword means, why this @override is legal, and what the logic
  //   behind this implementation is. 
  //   We have not gone over covariants in lecture, so you will need to
  //   look up the covariant keyword in the Dart language documentation.

  // this method checks whether or not the current drawing is the same as the drawing represented by oldDelegate
  // if the drawing is the same, then the user doesn't have to repaint
  // if the drawing is different, then the user should repaint in order to not get unexpected errors
  @override
  bool shouldRepaint(covariant DrawingPainter oldDelegate) {
    return oldDelegate._drawing != _drawing;
  }
}
