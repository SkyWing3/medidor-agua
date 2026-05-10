import 'package:flutter/material.dart';
import 'package:medidor_agua/src/presentation/widgets/state_chip.dart';

class ItemCard extends StatelessWidget {
  const ItemCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12,
              children: [
                CircleAvatar(radius: 28),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 8,
                    children: [
                      Text(
                        'Juan Perez',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      IconWithText(text: 'MED-98765', icon: Icons.watch_later),
                    ],
                  ),
                ),
                StateChipWidget(state: StateChip.active),
              ],
            ),
            IconWithText(
              text: 'Calle Avellaneda 123, B Centro',
              icon: Icons.location_on,
            ),
            Divider(),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Ultima lectura: 15 Oct',
                    style: TextStyle(
                      color: Colors.grey,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () {},
                    label: Text('Registrar lectura'),
                    icon: Icon(Icons.arrow_forward_ios),
                    iconAlignment: IconAlignment.end,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class IconWithText extends StatelessWidget {
  const IconWithText({super.key, required this.text, required this.icon});

  final String text;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 4,
      children: [
        Icon(icon, color: Colors.grey),
        Text(text, style: TextStyle(color: Colors.grey)),
      ],
    );
  }
}
