import 'package:flutter/material.dart';

class FoodCard extends StatelessWidget {
  final String name;
  final String price;
  final double rating;

  const FoodCard({
    super.key,
    required this.name,
    required this.price,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    // 7. CONTAINER
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      // 5. STACK
      child: Stack(
        children: [
          // 8. PADDING
          Padding(
            padding: const EdgeInsets.all(12.0),
            // 4. ROW
            child: Row(
              children: [
                // 7. CONTAINER
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    image: const DecorationImage(
                      image: NetworkImage(
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQnGCpOwvNaHQ4SHAoCwSNj65F5AlurIZGrBQ&s'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                // 9. SIZEDBOX
                const SizedBox(width: 12),

                // 6. EXPANDED
                Expanded(
                  // 4. COLUMN
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name,
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      // 4. ROW
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.green, size: 16),
                          const SizedBox(width: 4),
                          Text(rating.toString()),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(price,
                          style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.green)),
                    ],
                  ),
                ),

                // 6. FLEXIBLE
                Flexible(
                  // 8. CENTER
                  child: Center(
                    // 8. ALIGN
                    child: Align(
                      alignment: Alignment.centerRight,
                      // 12. ELEVATEDBUTTON
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          shape: const CircleBorder(),
                          padding: const EdgeInsets.all(10),
                        ),
                        child: const Icon(Icons.add, size: 20),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // 5. STACK - Badge
          Positioned(
            top: 5,
            right: 5,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text('NEW',
                  style: TextStyle(color: Colors.white, fontSize: 10)),
            ),
          ),
        ],
      ),
    );
  }
}
