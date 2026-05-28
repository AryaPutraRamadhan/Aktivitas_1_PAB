import 'package:flutter/material.dart';

class TravelGoDestination extends StatelessWidget {
  const TravelGoDestination({super.key});

  @override
  Widget build(BuildContext context) {
    final destinations = [
      {
        'title': 'Bali',
        'subtitle': 'Beach & culture',
        'image': 'https://picsum.photos/id/1056/300/200',
      },
      {
        'title': 'Paris',
        'subtitle': 'City of lights',
        'image': 'https://picsum.photos/id/1062/300/200',
      },
      {
        'title': 'Tokyo',
        'subtitle': 'Modern & tradition',
        'image': 'https://picsum.photos/id/1074/300/200',
      },
      {
        'title': 'New York',
        'subtitle': 'Urban skyline',
        'image': 'https://picsum.photos/id/1084/300/200',
      },
    ];

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ...destinations.map(
              (destination) => Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.grey.shade100,
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.horizontal(
                          left: Radius.circular(16),
                        ),
                        child: Image.network(
                          destination['image']!,
                          height: 100,
                          width: 100,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                destination['title']!,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                destination['subtitle']!,
                                style: const TextStyle(color: Colors.black54),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
