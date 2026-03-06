import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Color Shop",
      theme: ThemeData(
        primaryColor: Colors.deepPurple,
        scaffoldBackgroundColor: Colors.grey.shade100,
      ),
      home: ProductPage(),
    );
  }
}

class ProductPage extends StatelessWidget {

  final List<Map<String, dynamic>> products = [
    {
      "name": "Laptop",
      "price": 800,
      "color": Colors.blue,
      "desc": "High performance laptop"
    },
    {
      "name": "Phone",
      "price": 500,
      "color": Colors.orange,
      "desc": "Smartphone with great camera"
    },
    {
      "name": "Headphones",
      "price": 120,
      "color": Colors.green,
      "desc": "Noise cancelling headphones"
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Shop Products"),
        backgroundColor: Colors.deepPurple,
      ),
      body: GridView.builder(
        padding: EdgeInsets.all(15),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {

          var product = products[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductDetailPage(product: product),
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: product["color"].withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  Icon(Icons.shopping_bag,
                      size: 60,
                      color: product["color"]),

                  SizedBox(height: 10),

                  Text(product["name"],
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),

                  Text("\$${product["price"]}",
                      style: TextStyle(
                          color: Colors.black54)),

                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class ProductDetailPage extends StatelessWidget {

  final Map product;

  ProductDetailPage({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product["name"]),
        backgroundColor: product["color"],
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [

            Icon(Icons.shopping_bag,
                size: 120,
                color: product["color"]),

            SizedBox(height: 20),

            Text(product["name"],
                style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold)),

            SizedBox(height: 10),

            Text(product["desc"]),

            SizedBox(height: 20),

            Text("\$${product["price"]}",
                style: TextStyle(
                    fontSize: 22,
                    color: product["color"])),

            SizedBox(height: 30),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: product["color"],
                padding: EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 15),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
              ),
              onPressed: () {

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PaymentPage(product: product),
                  ),
                );

              },
              child: Text("Add to Cart & Pay"),
            )
          ],
        ),
      ),
    );
  }
}

class PaymentPage extends StatelessWidget {

  final Map product;

  PaymentPage({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Payment"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [

            Card(
              color: Colors.deepPurple.shade50,
              child: ListTile(
                leading: Icon(Icons.shopping_bag,
                    color: product["color"]),
                title: Text(product["name"]),
                subtitle: Text("Price: \$${product["price"]}"),
              ),
            ),

            SizedBox(height: 30),

            ListTile(
              leading: Icon(Icons.credit_card,
                  color: Colors.deepPurple),
              title: Text("Credit Card"),
            ),

            ListTile(
              leading: Icon(Icons.account_balance_wallet,
                  color: Colors.deepPurple),
              title: Text("UPI / Wallet"),
            ),

            Spacer(),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding: EdgeInsets.symmetric(
                    horizontal: 60,
                    vertical: 15),
              ),
              onPressed: () {

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SuccessPage(),
                  ),
                );

              },
              child: Text("Pay Now"),
            )

          ],
        ),
      ),
    );
  }
}

class SuccessPage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade50,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Icon(Icons.check_circle,
                size: 120,
                color: Colors.green),

            SizedBox(height: 20),

            Text(
              "Payment Successful!",
              style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.green),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
              ),
              onPressed: () {
                Navigator.popUntil(
                    context, (route) => route.isFirst);
              },
              child: Text("Back to Shop"),
            )

          ],
        ),
      ),
    );
  }
}