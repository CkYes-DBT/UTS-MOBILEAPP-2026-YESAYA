import 'package:flutter/material.dart';
import '../widgets/product_card.dart';
import 'profile_page.dart';

class ProductsPage extends StatelessWidget {
  final List<Map<String, String>> products = const [
    {'name': 'Shoe', 'desc': 'Comfortable shoes', 'price': '\$49.99'},
    {'name': 'T-Shirt', 'desc': 'Soft cotton', 'price': '\$19.99'},
    {'name': 'Headphones', 'desc': 'Noise-cancelling', 'price': '\$99.99'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
          appBar: AppBar(
            title: Text(
              'Products',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
            centerTitle: true,
            backgroundColor: Color.fromARGB(255, 115, 49, 125),
            elevation: 0,
            iconTheme: IconThemeData(color: Colors.white),
            actions: [
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProfilePage('Guest', 'guest@example.com'),
                    ),
                  );
                },
                child: Container(
                  margin: EdgeInsets.only(right: 12),
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.person,
                    color: Colors.white,
                    size: 22,
                  ),
                ),
              ),
            ],
          ),
          backgroundColor: Colors.white,
          body: ListView.builder(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            itemCount: products.length,
            itemBuilder: (context, index) {
              return ProductCard(
                products[index]['name']!,
                products[index]['desc']!,
                products[index]['price']!,
                () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Purchased ${products[index]['name']}'),
                      backgroundColor: Colors.black,
                      behavior: SnackBarBehavior.fixed,
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
              );
            },
          ),
        );
  }
}
