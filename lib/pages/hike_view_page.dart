import 'package:flutter/material.dart';
import '../models/hike.dart';
import 'hike_edit_page.dart';

class HikeViewPage extends StatelessWidget {
  final Hike hike;
  const HikeViewPage({Key? key, required this.hike}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hike Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => HikeEditPage(existing: hike)),
              );
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Name: ${hike.name}'),
            Text('Location: ${hike.location}'),
            Text('Date: ${hike.date}'),
            Text('Parking: ${hike.parking}'),
            Text('Length: ${hike.lengthKm} km'),
            Text('Difficulty: ${hike.difficulty}'),
            if (hike.description != null && hike.description!.isNotEmpty) Text('Desc: ${hike.description}'),
          ],
        ),
      ),
    );
  }
}
