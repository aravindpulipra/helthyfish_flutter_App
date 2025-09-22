import 'package:flutter/material.dart';
import 'package:healthyfish/singleproduct.dart';

class Backwater extends StatefulWidget {
  final List<dynamic>? n;
  final dynamic user_idd;

  const Backwater({super.key, this.n, this.user_idd});

  @override
  State<Backwater> createState() => _BackwaterState();
}

class _BackwaterState extends State<Backwater> {
  final List<String> fallbackImages = [
    "assets/tilapiaa.jpeg",
    "assets/thaistyle.jpeg",
    "assets/seefish.jpeg",
    "assets/kilimeen.jpeg",
    "assets/one.jpeg",
    "assets/two.jpeg",
    "assets/three.jpeg",
    "assets/four.jpeg",
  ];

  final List<String> fallbackTitles = [
    "Tilapia",
    "Thai Style Fish",
    "See Fish",
    "Kilimeen",
    "Catla",
    "Indian Mackerel",
    "Pinch Perch",
    "Tilapia/Jilebi Fish",
  ];

  final List<String> fallbackPrices = [
    "199.00/500g",
    "299.00/500g",
    "199.00/500g",
    "179.00/500g",
    "199.00/500g",
    "299.00/500g",
    "199.00/500g",
    "179.00/500g",
  ];

  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    final hasData = widget.n != null && widget.n!.isNotEmpty;

    return Scaffold(
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : (!hasData)
              ? const Center(child: Text("No data found"))
              : Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GridView.builder(
                    itemCount: widget.n!.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 8.0,
                      mainAxisSpacing: 8.0,
                      childAspectRatio: 0.8,
                    ),
                    itemBuilder: (context, index) {
                      final item = widget.n![index];

                      String title;
                      String price;
                      String imagePath;

                      if (item is Map<String, dynamic>) {
                        title = item['name'] ??
                            fallbackTitles[index % fallbackTitles.length];
                        price = item['price'] ??
                            fallbackPrices[index % fallbackPrices.length];

                        if (item['image'] != null &&
                            item['image'].toString().isNotEmpty) {
                          final rawImage = item['image'].toString().trim();
                          if (rawImage.startsWith('http')) {
                            imagePath = rawImage;
                          } else {
                            final cleanedPath = rawImage.startsWith('/')
                                ? rawImage.substring(1)
                                : rawImage;
                            imagePath =
                                'https://meatshop.b4production.com/$cleanedPath';
                          }
                        } else {
                          imagePath =
                              fallbackImages[index % fallbackImages.length];
                        }
                      } else {
                        title = fallbackTitles[index % fallbackTitles.length];
                        price = fallbackPrices[index % fallbackPrices.length];
                        imagePath = fallbackImages[index % fallbackImages.length];
                      }

                      final fallbackImage =
                          fallbackImages[index % fallbackImages.length];

                      // ✅ Return inside itemBuilder
                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.white70,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.4),
                              spreadRadius: 4,
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Expanded(
                              child: InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => singlepdct(
                                        item: item is Map<String, dynamic>
                                            ? item
                                            : {},
                                        i: fallbackImages[index],
                                      ),
                                    ),
                                  );
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: imagePath.startsWith('http')
                                      ? Image.network(
                                          imagePath,
                                          fit: BoxFit.cover,
                                          width: double.infinity,
                                          errorBuilder:
                                              (context, error, stackTrace) =>
                                                  Image.asset(fallbackImage,
                                                      fit: BoxFit.cover),
                                        )
                                      : Image.asset(
                                          imagePath,
                                          fit: BoxFit.cover,
                                          width: double.infinity,
                                        ),
                                ),
                              ),
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 4.0),
                              child: Text(
                                title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            Text(
                              price,
                              style: const TextStyle(
                                color: Colors.black87,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 8),
                          ],
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}
