import 'package:flutter/material.dart';

import '../models/draw_actions/draw_actions.dart';
import '../models/drawing.dart';
import '../models/tools.dart';

class DrawingProvider extends ChangeNotifier {
  Drawing? _drawing; // used to create a cached drawing via replay of past actions
  DrawAction _pendingAction = NullAction();
  Tools _toolSelected = Tools.none;
  Color _colorSelected = Colors.blue;

  final List<DrawAction> _pastActions;
  final List<DrawAction> _futureActions;

  final double width;
  final double height;

  DrawingProvider({required this.width, required this.height})
      : _pastActions = [],
        _futureActions = [];

  Drawing get drawing {
    if (_drawing == null) {
      _createCachedDrawing();
    }
    return _drawing!;
  }

  // TODO(required): Document this method. What is its purpose?
  set pendingAction(DrawAction action) {
    _pendingAction = action;
    _invalidateAndNotify();
  }

  DrawAction get pendingAction => _pendingAction;

  // TODO(required): Document this method. What is its purpose?
  set toolSelected(Tools aTool) {
    _toolSelected = aTool;
    _invalidateAndNotify();
  }

  Tools get toolSelected => _toolSelected;

  // TODO(required): Document this method. What is its purpose? When should you call it?
  set colorSelected(Color color) {
    _colorSelected = color;
    _invalidateAndNotify();
  }
  Color get colorSelected => _colorSelected;

  // TODO(required): Implement and document this method. 
  //   Your implementation should make _drawing be a 
  //   new Drawing using either all the pastActions or the pastActions 
  //   since the last ClearAction.
  _createCachedDrawing() {

  }

  // TODO(required): Document this method -- what does it accomplish?
  _invalidateAndNotify() {
    _drawing = null;
    notifyListeners();
  }

  // TODO(required): Implement and document this method
  add(DrawAction action) {

  }

  // TODO(required): Implement and document this method
  //   your implementation must be able to undo a clear by 
  //   restoring the drawing to how it looked prior to being cleared
  undo() {

  }

  // TODO(required): Implement and document this method
  redo() {

  }

  // TODO(required); Implement this and document it
  //   Your implementation must be undo()able
  clear() {

  }
}
