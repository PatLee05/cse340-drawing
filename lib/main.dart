import 'package:drawing_with_undo/providers/drawing_provider.dart';
import 'package:drawing_with_undo/views/draw_area.dart';
import 'package:drawing_with_undo/views/palette.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  const drawAreaWidth = 400.0;
  const drawAreaHeight = 400.00;
  runApp(
    ChangeNotifierProvider(
      create: (context) => DrawingProvider(width: drawAreaWidth, height: drawAreaHeight) , 
      child: const MainApp(width: drawAreaWidth, height: drawAreaHeight)
    )
  );
}


class MainApp extends StatelessWidget {
  const MainApp({super.key, required this.width, required this.height});

  final double width;
  final double height; 

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // to not cover the clear button
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Drawing App'),
          actions: <Widget>[
            const Text('Select a drawing tool to start drawing!'),
            IconButton(
              icon: const Icon(Icons.undo_rounded, semanticLabel: 'Undo action',),
              onPressed: () {
                _undo(context);
              },  
              tooltip: 'Undo Action',
            ),
            IconButton(
              onPressed: () {
                _redo(context);
              }, 
              icon: const Icon(Icons.redo_rounded, semanticLabel: 'Redo action',), 
              tooltip: 'Redo Action',
            ),
            IconButton(
              onPressed: () {
                _clear(context);
              }, 
              icon: const Icon(Icons.clear_rounded, semanticLabel: 'Clear drawing',), 
              tooltip: 'Clear Drawing',
            ),

          ]
        ),
        drawer: Drawer(
          semanticLabel: 'Drawing Tools and Colors',
          child: Palette(context),
        ),
        body: Center(
          child: Container(
            decoration: BoxDecoration(border: Border.all(color: Colors.black)),
            child: DrawArea(width: width, height: height),
          ),
        ),
        
      ),
    );
  } // build

  void _undo(BuildContext context) {
    Provider.of<DrawingProvider>(context, listen: false).undo();
  }

  void _redo(BuildContext context) {
    Provider.of<DrawingProvider>(context, listen: false).redo();
  }

  void _clear(BuildContext context) {
    Provider.of<DrawingProvider>(context, listen: false).clear();
  }

}
