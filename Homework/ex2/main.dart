import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

enum Buttons { primary, secondary, disabled }

enum IconPosition { left, right }

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Custom Button')),
        body: Padding(
          padding: EdgeInsets.all(40),
          child: Column(
            children: [

              CustomButton(
                label: 'Submit', 
                icon: Icons.check, 
                buttons: Buttons.primary,
              ),
              SizedBox(height: 20,),

              CustomButton(
                label: 'Time', 
                icon: Icons.access_time,
                buttons: Buttons.secondary,
                iconPosition: IconPosition.right,
              ),
              SizedBox(height: 20,),

              CustomButton(
                label: 'Account', 
                icon: Icons.account_tree, 
                buttons: Buttons.disabled, 
                iconPosition: IconPosition.right,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final IconPosition iconPosition;
  final Buttons buttons;

  const CustomButton({
    super.key,
    required this.label,
    required this.icon,
    this.iconPosition = IconPosition.left,
    this.buttons = Buttons.disabled,
  });

  Color get backgroundColor {
    switch (buttons) {
      case Buttons.primary:
        return Colors.blue;
      case Buttons.secondary:
        return Colors.green;
      case Buttons.disabled:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final iconWidget = Icon(
      icon, 
      color: Colors.purple,
      );
    final textWidget = Text(
      label,
      style: TextStyle(
        color: Colors.purpleAccent,
        fontSize: 20,
        ),
    );

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: iconPosition == IconPosition.left
          ?[iconWidget, SizedBox(width: 8), textWidget]
          :[textWidget, SizedBox(width: 8,), iconWidget],
      ),
    );
  }
}
