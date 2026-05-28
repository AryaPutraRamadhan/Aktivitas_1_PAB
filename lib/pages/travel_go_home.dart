import 'package:flutter/material.dart';
import 'suite_room_detail_page.dart';

class TravelGoHome extends StatelessWidget {
  const TravelGoHome({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                'https://images.pexels.com/photos/8092137/pexels-photo-8092137.jpeg',
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.85,
              children: [
                _buildRoomCard(
                  context,
                  'Suite Room',
                  '\$100',
                  'https://images.pexels.com/photos/36852544/pexels-photo-36852544.jpeg',
                  isClickable: true,
                ),
                _buildRoomCard(
                  context,
                  'Villa Room',
                  '\$100',
                  'https://images.pexels.com/photos/34389381/pexels-photo-34389381.jpeg',
                ),
                _buildRoomCard(
                  context,
                  'Villa 2 Room',
                  '\$100',
                  'https://images.pexels.com/photos/36852544/pexels-photo-36852544.jpeg',
                ),
                _buildRoomCard(
                  context,
                  'Villa 3 Room',
                  '\$100',
                  'https://images.pexels.com/photos/34389381/pexels-photo-34389381.jpeg',
                ),
              ],
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey.shade300,
                  elevation: 0,
                ),
                onPressed: () {},
                child: const Text(
                  'Book Now',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRoomCard(
    BuildContext context,
    String title,
    String price,
    String imageUrl, {
    bool isClickable = false,
  }) {
    return GestureDetector(
      onTap: () {
        if (isClickable) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const SuiteRoomDetailPage(),
            ),
          );
        }
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black12, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(10),
                ),
                child: Image.network(imageUrl, fit: BoxFit.cover),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Column(
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    price,
                    style: const TextStyle(
                      color: Colors.black87,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
