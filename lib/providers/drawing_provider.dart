import 'package:flutter/material.dart';

import '../models/draw_actions/draw_actions.dart';
import '../models/drawing.dart';
import '../models/tools.dart';

class DrawingProvider extends ChangeNotifier {
  Drawing? _drawing; // used to create a cached drawing via replay of past actions
  DrawAction _pendingAction = NullAction();
  Tools _toolSelected = Tools.none;
  Color _colorSelected = Colors.white;

  final List<DrawAction> _pastActions;
  final List<DrawAction> _futureActions;

  final double width;
  final double height;

  // constructor
  // initializes pastActions and futureActions for undo and redo
  DrawingProvider({required this.width, required this.height})
      : _pastActions = [],
        _futureActions = [];

  // get the current drawing 
  // if no drawing is on the canvas, it will create a new cached drawing
  // a new cached drawing will be a new drawing based on pastActions since the last clearAction
  Drawing get drawing {
    if (_drawing == null) {
      _createCachedDrawing();
    }
    return _drawing!;
  }

  // this method takes in an action done by the user and saves it into pendingAction
  // it then calls _invalidateAndNotify, which clears the current drawing and notify listeners
  // its purpose is to make a new drawing with the new action added into it
  set pendingAction(DrawAction action) {
    _pendingAction = action;
    _invalidateAndNotify();
  }

  DrawAction get pendingAction => _pendingAction;

  // this method takes in a drawing tool chosen by the user
  // there are several types of drawing tools, which will each behave differently
  // by choosing a drawing tool, the user is choosing how the next actions will behave
  // it then calls _invalidateAndNotify, which clears the current drawing and notify listeners
  set toolSelected(Tools aTool) {
    _toolSelected = aTool;
    _invalidateAndNotify();
  }

  Tools get toolSelected => _toolSelected;

  // this method takes in a color, which determines what color the (drawing) stroke is in
  // the color chosen will be used for any following actions until the user changes the color
  // this method should be called when the user wants to change the color of the strokes
  set colorSelected(Color color) {
    _colorSelected = color;
    _invalidateAndNotify();
  }
  Color get colorSelected => _colorSelected;

  //   Your implementation should make _drawing be a 
  //   new Drawing using either all the pastActions or the pastActions 
  //   since the last ClearAction.

  // this method replaces the current drawing with a new drawing that has all the _pastActions
  // or the pastActions since the last clearAction
  _createCachedDrawing() {
    _drawing = Drawing(_pastActions, width: width, height: height);
  }

  // this method invalidates the current drawing, setting it to a null value, essentially deleting it
  // it then notifies any listeners (consumers) of the change
  _invalidateAndNotify() {
    _drawing = null;
    notifyListeners();
  }

  // this method takes in an action and adds it to _pastActions
  // it then calls _createCachedDrawing() and notify the listeners to the changes
  // by calling _createCachedDrawing(), it essentially creates a new drawing based on _pastActions
  // which now has the new action added into it
  add(DrawAction action) {
    _pastActions.add(action);
    _futureActions.clear();
    _createCachedDrawing();
    notifyListeners();
  }

  //   your implementation must be able to undo a clear by 
  //   restoring the drawing to how it looked prior to being cleared

  // this method undoes the most recent action
  // since we are using a stack, it has a LIFO data structure
  // so we can call the most recent action in _pastActions and add it to _futureActions
  // by adding it to _futureActions, it will allow us to call redo on that same action 
  undo() {
    if (_pastActions.last == ClearAction()) {
      _pastActions.removeLast();
      _createCachedDrawing();
      notifyListeners();
    } else if (_pastActions.isNotEmpty) {
      _futureActions.add(_pastActions.last);
      _pastActions.removeLast();
      _createCachedDrawing();
      notifyListeners();
    }
  }

  // this method redo the most recent undo
  // since we are using a stack, it has a LIFO data structure
  // so we can call the most recent action in _futureActions and add it to _pastActions
  // adding it to _pastActions allow us to undo the redo
  redo() {
    if (_futureActions.isNotEmpty) {
      _pastActions.add(_futureActions.last);
      _futureActions.removeLast();
      _createCachedDrawing();
      notifyListeners();
    }
  }

  //   Your implementation must be undo()able
  // this method clears the current canvas (drawing) and replace it with an empty drawing
  // it also clears the _futureActions stack, since it counts as an action
  // it then notifies any listeners/consumers about the change
  clear() {
    _futureActions.clear();
    _pastActions.add(ClearAction());

    _drawing = Drawing([], width: width, height: height);
    notifyListeners();
  }
}
