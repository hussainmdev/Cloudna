import 'package:material_ui/material_ui.dart';

class OnlineIndicator extends StatelessWidget {
  const OnlineIndicator({super.key, required this.isOnline});

  final bool isOnline;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: CircleAvatar(
        radius: 6,
        backgroundColor: isOnline ? Colors.green : Colors.grey,
      ),
    );
  }
}
