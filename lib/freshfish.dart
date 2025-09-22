import 'package:flutter/material.dart';
import 'package:healthyfish/singleproduct.dart';

class FreshFish extends StatefulWidget {
  final dynamic user_idd;
  final List<dynamic>? n;

  const FreshFish({super.key,this.user_idd,this.n});

  @override
  State<FreshFish> createState() => _FreshFishState();
}

class _FreshFishState extends State<FreshFish> {
  final List<String> fi = [
    "assets/ayla.jpeg",
    "assets/barbequed.jpeg",
    "assets/crb.jpeg",
    "assets/freshfish.jpeg",
    "assets/one.jpeg",
    "assets/two.jpeg",
    "assets/three.jpeg",
    "assets/four.jpeg",
  ];

  final List<String> ft = [
    "Ayla / Mackerel",
    "Barbequed Fish",
    "Crab",
    "Fresh Fish Combo",
    "Catla",
    "Indian Mackerel",
    "Kilimeen / Perch",
    "Tilapia / Jilebi Fish",
  ];

  final List<String> fp = [
    "₹199.00 / 500g",
    "₹249.00 / 500g",
    "₹299.00 / 500g",
    "₹399.00 / 1kg",
    "₹199.00 / 500g",
    "₹299.00 / 500g",
    "₹199.00 / 500g",
    "₹179.00 / 500g",
  ];
   bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          itemCount: widget.n?.length ?? fi.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 8.0,
            mainAxisSpacing: 8.0,
            childAspectRatio: 0.75,
          ),
          itemBuilder: (BuildContext context, int index) {
            final item=widget.n!=null ? widget.n![index]:null;
            final title=item!=null? item['name']:ft[index];
            final price=item!=null ? item['price']:fp[index];

            return Container(
              decoration: BoxDecoration(
                color: Colors.white70,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 5,
                    blurRadius: 7,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(
                    flex: 3,
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => singlepdct(
                              i: fi[index],
                              item: item,// you can pass additional data if needed
                            ),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image.asset(
                          fi[index],
                          fit: BoxFit.cover,
                          width: double.infinity,
                          errorBuilder: (context, error, stackTrace) =>
                              const Icon(Icons.error),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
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
