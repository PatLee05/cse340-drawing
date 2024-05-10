import 'package:drawing_with_undo/models/tools.dart';
import 'package:drawing_with_undo/providers/drawing_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Palette extends StatelessWidget {
  const Palette(BuildContext context, {super.key});

  // TODO(required): Finish the implementation of this method and document it.
  //   This method should return a ListView widget that contains a list of
  //   Clickable elements to use to choose the tool and color to draw with.
  //   Add more colors so that your users can be expressive
  @override
  Widget build(BuildContext context) {
    return Consumer<DrawingProvider>(
      builder: (context, drawingProvider, unchangingChild) => ListView(
        scrollDirection: Axis.vertical,
        children: [
          const DrawerHeader(
            child: Text('Tools and Colors'),
          ),
          _buildToolButton(name: 'Line', icon: Icons.timeline_sharp, tool: Tools.line, provider: drawingProvider),
          _buildToolButton(name: 'Stroke', icon: Icons.brush, tool: Tools.stroke, provider: drawingProvider),
          // Add missing tools here
          const Divider(),
          _buildColorButton('Red', Colors.red, drawingProvider),
          _buildColorButton('Green', Colors.green, drawingProvider),
          // Add more colors here
        ],
      ),
    );
  }

  // TODO(required): Implement and document this method
  //  This method should return an InkWell widget that, when tapped, sets the
  //  toolSelected property of the provider to the given tool.
  //  If the tool is already selected, it should set the toolSelected property to Tools.none.
  //  If a tool is currently selected, that should be visible and denoted via Semantics
  //  Make sure that you make your tap targets big enough for someone to reliably hit with their finger. 
  Widget _buildToolButton({required String name, required IconData icon, required Tools tool, required DrawingProvider provider}) {
    return const Placeholder(); // delete this line
  }

  // TODO(required): Implement and document this method
  //  This method should return an InkWell widget that, when tapped, sets the
  //  colorSelected property of the provider to the given color.
  //  If a color is currently selected, that should be visible and denoted via Semantics
  //  Make sure that you make your tap targets big enough for someone to reliably hit with their finger. 
  Widget _buildColorButton(String name, Color color,  DrawingProvider provider) {
    return const Placeholder(); // delete this line
  }

}
