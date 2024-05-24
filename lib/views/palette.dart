import 'package:drawing_with_undo/models/tools.dart';
import 'package:drawing_with_undo/providers/drawing_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Palette extends StatelessWidget {
  const Palette(BuildContext context, {super.key});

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
          // we call _buildToolButton to create buttons for the user to choose which tool they want to use
          // each tool has a different behavior so the user can become creative in their drawings
          _buildToolButton(name: 'Line', icon: Icons.timeline_sharp, tool: Tools.line, provider: drawingProvider),
          _buildToolButton(name: 'Stroke', icon: Icons.brush, tool: Tools.stroke, provider: drawingProvider),
          // Add missing tools here
          _buildToolButton(name: 'Oval', icon: Icons.circle_outlined, tool: Tools.oval, provider: drawingProvider),
          const Divider(),
          // we call _buildColorButton to create buttons for the user to choose which color they want to draw with
          // it is possible to use multiple colors in one drawing
          _buildColorButton('Red', Colors.red, drawingProvider),
          _buildColorButton('Yellow', Colors.yellow, drawingProvider),
          _buildColorButton('Green', Colors.green, drawingProvider),
          _buildColorButton('Blue', Colors.blue, drawingProvider),
          _buildColorButton('White', Colors.white, drawingProvider),
          // Add more colors here
        ],
      ),
    );
  }

  //  This method should return an InkWell widget that, when tapped, sets the
  //  toolSelected property of the provider to the given tool.
  //  If the tool is already selected, it should set the toolSelected property to Tools.none.
  //  If a tool is currently selected, that should be visible and denoted via Semantics
  //  Make sure that you make your tap targets big enough for someone to reliably hit with their finger. 
  Widget _buildToolButton({required String name, required IconData icon, required Tools tool, required DrawingProvider provider}) {
    bool isSelected = provider.toolSelected == tool;
    // returns an Inkwell widget
    return InkWell(
      onTap: () {
        Tools prevTool = provider.toolSelected;
              if (prevTool != tool) {
                provider.toolSelected = tool;
              } else {
                provider.toolSelected = Tools.none;
              }
      },
      // creates an iconbutton that when pressed, will select the corresponding tool
      // if the current selected tool is the previously selected tool, the toolSelected property will be Tools.none
        child: Semantics(
          label: isSelected ? '$name drawing tool selected' : '',
          child: Container(
            color: isSelected ? Colors.grey[300] : Colors.transparent,
            child: IconButton(
                onPressed: () {
                  if (provider.toolSelected != tool) {
                    provider.toolSelected = tool;
                  } else {
                    provider.toolSelected = Tools.none;
                  }
                },
                // has icons, tooltips, and semantics to make more accessible
                icon: Icon(icon, semanticLabel: '$name drawing tool',),
                padding: const EdgeInsets.all(10.0),
                tooltip: '$name drawing tool',
                // the icon buttons have a bigger size so it is easy for someone to touch
                iconSize: 50,
              ),
          ),
        ),
    );
  }

  //  This method should return an InkWell widget that, when tapped, sets the
  //  colorSelected property of the provider to the given color.
  //  If a color is currently selected, that should be visible and denoted via Semantics
  //  Make sure that you make your tap targets big enough for someone to reliably hit with their finger. 
  Widget _buildColorButton(String name, Color color,  DrawingProvider provider) {
    bool isSelected = provider.colorSelected == color;
    // returns an Inkwell widget
    return InkWell(
      onTap: () {provider.colorSelected = color;},
      // creates an iconbutton that when pressed, will select the corresponding color
        child: Semantics(
          label: isSelected ? 'Color $name selected' : '',
          child: Container(
            color: isSelected ? Colors.grey[300] : Colors.transparent,
            child: IconButton(
                onPressed: () {provider.colorSelected = color;},
                // has icons, tooltips, and semantics to make more accessible
                // the color of the icon is the corresponding color
                icon: Icon(Icons.square, semanticLabel: 'Color $name', color: color,),
                padding: const EdgeInsets.all(10.0),
                tooltip: 'Color $name',
                // the icon buttons have a bigger size so it is easy for someone to touch
                iconSize: 50,
              ),
          ),
        ),
    );
  }
}