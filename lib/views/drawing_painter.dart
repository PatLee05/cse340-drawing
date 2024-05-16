import 'package:drawing_with_undo/models/draw_actions/draw_actions.dart';
import 'package:drawing_with_undo/models/drawing.dart';
import 'package:drawing_with_undo/providers/drawing_provider.dart';
import 'package:flutter/material.dart';

class DrawingPainter extends CustomPainter {
  final Drawing _drawing;
  final DrawingProvider _provider;

  DrawingPainter(DrawingProvider provider) : _drawing = provider.drawing, _provider = provider;

  // TODO(required): Finish implementing and document this method
  // TODO(optional): Make this painter proportionately scale
  //  how it draws when the size passed is not the same as the Drawing's size
  @override
  void paint(Canvas canvas, Size size) {
    final Rect rect = Offset.zero & size;
    canvas.clipRect(rect); // make sure we don't scribble outside the lines.

    final erasePaint = Paint()..blendMode = BlendMode.clear;
    canvas.drawRect(rect, erasePaint);

    for (final action in _provider.drawing.drawActions){
      _paintAction(canvas, action, size);
    }

    // TODO(required): Add a couple lines of code here so that users get to see what they're 
    //  drawing live, as they draw it

  }

  // TODO(required): Finish implementing and document this method.
  //   Your implementation should handle all of the subclasses of DrawAction 
  //   that are defined in models/draw_actions/actions.
  //   TextAction, however, is optional.  
  // TODO(optional): Make this painter proportionately scale
  //  how it draws when the size passed is not the same as the Drawing's size
  void _paintAction(Canvas canvas, DrawAction action, Size size){
    final Rect rect = Offset.zero & size;
    final erasePaint = Paint()..blendMode = BlendMode.clear;

    switch (action) {
        case NullAction _:
          break;
        case ClearAction _:
          canvas.drawRect(rect, erasePaint);
          break;
        case LineAction lineAction:
          final paint = Paint()..color = lineAction.color
          ..strokeWidth = 2;
          canvas.drawLine(lineAction.point1, lineAction.point2, paint);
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
