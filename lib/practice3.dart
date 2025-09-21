import 'package:flutter/material.dart';
import 'package:quickalert/quickalert.dart';
import 'practice5.dart';

class Practice3 extends StatefulWidget {
  const Practice3({super.key});

  @override
  State<Practice3> createState() => _Practice3State();
}

class _Practice3State extends State<Practice3> {
  int _currentIndex = 0;
  String selectedAddress = "New Rajendra Nagar, Raipur";

  final List<String> categories = [
    "Shopping",
    "UPI",
    "Travel",
    "Grocery",
    "Bills",
    "Others"
  ];

  final List<String> addresses = [
    "Sadar bazar, Raipur",
    "New Rajendra Nagar, Raipur",
    "Gudiyari, Raipur",
    "Marine Drive, Raipur",
    "Sector 17, Raipur"
  ];

  final List<Map<String, String>> products = [
    {
      "name": "Shoes",
      "price": "Starting from ₹4,999",
      "image":
      "https://i.pinimg.com/736x/e8/b3/ca/e8b3ca0fffd0b0394bc04ad9e2d34787.jpg"
    },
    {
      "name": "Headphones",
      "price": "Starting from ₹2,499",
      "image":
      "https://i.pinimg.com/736x/0b/c0/26/0bc02631e7a34cd009e80280b5d1ccc8.jpg"
    },
    {
      "name": "Smart Watch",
      "price": "Starting from ₹1,999",
      "image":
      "https://i.pinimg.com/736x/f8/6f/44/f86f441aa40bc9ed6582fb759e32b8f4.jpg"
    },
    {
      "name": "T-shirt",
      "price": "Starting from ₹799",
      "image":
      "https://i.pinimg.com/750x/d4/74/a9/d474a91399768da825bb60502a15dac1.jpg"
    },
    {
      "name": "Mobiles",
      "price": "Starting from ₹9,999",
      "image":
      "https://i.pinimg.com/236x/e7/42/a9/e742a94d7bd81b5dd72174f8691e558d.jpg"
    },
    {
      "name": "TV",
      "price": "Starting from ₹15,499",
      "image":
      "https://i.pinimg.com/originals/e6/23/a5/e623a5b1083a0642570b6f6e8efc9dc6.jpg"
    },
    {
      "name": "Furniture",
      "price": "Starting from ₹7,499",
      "image":
      "https://i.pinimg.com/736x/c3/45/e1/c345e1cd10c785c7f4e592dfee9a01dd.jpg"
    },
    {
      "name": "Appliances",
      "price": "Starting from ₹5,999",
      "image":
      "https://i.pinimg.com/736x/19/96/fb/1996fbb9be678b5934ce293e9ed32f33.jpg"
    },
    {
      "name": "Beauty",
      "price": "Starting from ₹1,299",
      "image":
      "https://i.pinimg.com/736x/52/88/49/5288499a8e62be281d9e6268c97899f6.jpg"
    },
    {
      "name": "Toys",
      "price": "Starting from ₹699",
      "image":
      "https://i.pinimg.com/1200x/62/ce/2a/62ce2a82446fdcc379e24cba89a1b70e.jpg"
    },
    {
      "name": "Kitchen",
      "price": "Starting from ₹2,199",
      "image":
      "https://i.pinimg.com/originals/81/1e/44/811e44080fdc7f0958cb234a30ebf761.jpg"
    },
    {
      "name": "Clothes",
      "price": "Starting from ₹1,099",
      "image":
      "https://i.pinimg.com/564x/9c/cb/23/9ccb23a797a16bac237032f504c9ee24.jpg"
    },
  ];

  List<Map<String, String>> cart = [];
  String searchQuery = "";
  List<Map<String, String>> filteredProducts = [];

  @override
  void initState() {
    super.initState();
    filteredProducts = List.from(products);
  }

  void _showAddressDialog() {
    QuickAlert.show(
      context: context,
      type: QuickAlertType.info,
      title: "Choose Address",
      widget: SizedBox(
        height: 200,
        child: ListView.builder(
          itemCount: addresses.length,
          itemBuilder: (context, index) => ListTile(
            leading: const Icon(Icons.location_on),
            title: Text(addresses[index]),
            onTap: () {
              setState(() {
                selectedAddress = addresses[index];
              });
              Navigator.pop(context);
            },
          ),
        ),
      ),
      showCancelBtn: true,
      confirmBtnText: "Close",
      confirmBtnColor: Colors.deepPurple,
    );
  }

  void _showProductDetailDialog(Map<String, String> product) {
    List<Map<String, String>> variants = [];

    if (product["name"] == "Shoes") {
      variants = [
        {
          "name": "Air Jordan",
          "price": "10000",
          "image":
          "https://i.pinimg.com/236x/9d/fa/6f/9dfa6fa0d393f4d75813354ea07d7c85.jpg"
        },
        {
          "name": "Adidas",
          "price": "5000",
          "image":
          "https://i.pinimg.com/474x/74/02/88/740288474090991cf8c0538bcb46a57e.jpg"
        },
        {
          "name": "New Balance",
          "price": "7000",
          "image":
          "https://i.pinimg.com/originals/c5/4f/65/c54f65f7ee1c0a58897c1869d884f44b.jpg"
        },
        {
          "name": "Campus",
          "price": "8000",
          "image":
          "https://i.pinimg.com/736x/e5/5b/8a/e55b8af3855e5cd8a53b2accf8dce1d4.jpg"
        },
      ];
    } else if (product["name"] == "Headphones") {
      variants = [
        {
          "name": "Sony Headphones",
          "price": "10000",
          "image":
          "https://i.pinimg.com/564x/d0/aa/86/d0aa860e85658d971f8ab4740bdc7a88.jpg"
        },
        {
          "name": "Apple Headphones",
          "price": "5000",
          "image":
          "https://i.pinimg.com/736x/c2/8f/56/c28f56ccd3f3c632c3278f08c765998b.jpg"
        },
        {
          "name": "JBL Headphones",
          "price": "7000",
          "image":
          "https://i.pinimg.com/736x/9c/1f/fc/9c1ffc8871742521e3c58403bd6cc0a8.jpg"
        },
        {
          "name": "Boat Headphones",
          "price": "8000",
          "image":
          "https://i.pinimg.com/564x/8a/7d/c9/8a7dc91e72420e3bc9b976548cbca3c9.jpg"
        },
      ];
    } else if (product["name"] == "Smart Watch") {
      variants = [
        {
          "name": "Samsung Smartwatch",
          "price": "10000",
          "image":
          "https://i.pinimg.com/736x/e9/54/16/e954163713e3f5e9d72a6ed84e1cd644.jpg"
        },
        {
          "name": "Apple Smartwatch",
          "price": "5000",
          "image":
          "https://i.pinimg.com/474x/fc/c0/50/fcc050aa96d4cc596e706452ab5ef824.jpg"
        },
        {
          "name": "Fitband Smartwatch",
          "price": "7000",
          "image":
          "https://i.pinimg.com/736x/af/cc/76/afcc7651ad32ca5d7f7204c60ef37d71.jpg"
        },
        {
          "name": "Boat Smartwatch",
          "price": "8000",
          "image":
          "https://www.boat-lifestyle.com/cdn/shop/files/Artboard1_8f53218a-8c49-43d1-8d20-1e638e28b29e.png?v=1698825866"
        },
      ];
    }

    QuickAlert.show(
      context: context,
      type: QuickAlertType.info,
      title: variants.isNotEmpty ? "Select Variant" : "Product Unavailable",
      widget: variants.isNotEmpty
          ? SizedBox(
        height: 400,
        child: SingleChildScrollView(
          child: Column(
            children: variants.map((item) {
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    children: [
                      Image.network(item["image"]!, height: 100),
                      const SizedBox(height: 8),
                      Text(item["name"]!,
                          style:
                          const TextStyle(fontWeight: FontWeight.bold)),
                      Text("₹${item["price"]}",
                          style: const TextStyle(color: Colors.green)),
                      const SizedBox(height: 8),
                      ElevatedButton.icon(
                        onPressed: () {
                          setState(() {
                            cart.add({
                              'name': item['name']!,
                              'price': item['price']!,
                              'image': item['image']!,
                            });
                          });
                          Navigator.pop(context);
                          QuickAlert.show(
                            context: context,
                            type: QuickAlertType.success,
                            text: "${item["name"]} added to cart!",
                            autoCloseDuration:
                            const Duration(seconds: 2),
                            showConfirmBtn: false,
                          );
                        },
                        icon: const Icon(Icons.add_shopping_cart,
                            color: Colors.white),
                        label: const Text(
                          "Add to Cart",
                          style: TextStyle(color: Colors.white),
                        ),
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepPurple),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      )
          : const Padding(
        padding: EdgeInsets.symmetric(vertical: 12),
        child: Text(
          "Sorry, currently no products are available. Please try again later.",
          style: TextStyle(fontSize: 16),
        ),
      ),
      showCancelBtn: false,
      confirmBtnText: 'Close',
      confirmBtnColor: Colors.deepPurple,
    );
  }

  Widget _buildShoppingScreen() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),
        SizedBox(
          height: 50,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            itemCount: categories.length,
            itemBuilder: (context, index) => Container(
              margin: const EdgeInsets.symmetric(horizontal: 8),
              padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.deepPurple[100],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                categories[index],
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: GestureDetector(
            onTap: _showAddressDialog,
            child: Row(
              children: [
                const Icon(Icons.home, color: Colors.deepPurple),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    selectedAddress,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600, fontSize: 16),
                  ),
                ),
                const Icon(Icons.edit_location, color: Colors.deepPurple),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Container(
            height: 45,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
            ),
            child: TextField(
              decoration: const InputDecoration(
                icon: Icon(Icons.search, color: Colors.grey),
                hintText: "Search products...",
                border: InputBorder.none,
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value.toLowerCase();
                  filteredProducts = products.where((product) {
                    final name = product["name"]!.toLowerCase();
                    return name.contains(searchQuery);
                  }).toList();
                });
              },
            ),
          ),
        ),
        const SizedBox(height: 10),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 0.65,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: filteredProducts.length,
            itemBuilder: (context, index) {
              final product = filteredProducts[index];
              return GestureDetector(
                onTap: () {
                  _showProductDetailDialog(product);
                },
                child: Card(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(
                            product["image"]!,
                            height: 90,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          product["name"]!,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        Text(
                          product["price"]!,
                          style: const TextStyle(
                              color: Colors.deepPurple, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        )
      ],
    );
  }

  Widget _buildTravelScreen() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Book Your Flight",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const TextField(
                    decoration: InputDecoration(
                      labelText: "From",
                      prefixIcon: Icon(Icons.flight_takeoff),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const TextField(
                    decoration: InputDecoration(
                      labelText: "To",
                      prefixIcon: Icon(Icons.flight_land),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const TextField(
                    decoration: InputDecoration(
                      labelText: "Departure Date",
                      prefixIcon: Icon(Icons.calendar_today),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const TextField(
                    decoration: InputDecoration(
                      labelText: "Passengers",
                      prefixIcon: Icon(Icons.people),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        QuickAlert.show(
                          context: context,
                          type: QuickAlertType.success,
                          title: 'Flight Search',
                          text: 'Searching for available flights...',
                          autoCloseDuration: const Duration(seconds: 2),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        "Search Flights",
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 30),
          const Text(
            "Popular Destinations",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 180,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildDestinationCard(
                  "Mumbai",
                  "https://i.pinimg.com/236x/44/c3/cd/44c3cdf5809982837156728706ca1eb7.jpg",
                  "From ₹3,499",
                ),
                _buildDestinationCard(
                  "Delhi",
                  "https://i.pinimg.com/1200x/5f/b1/11/5fb1113857a8564016b642307cc49e70.jpg",
                  "From ₹2,999",
                ),
                _buildDestinationCard(
                  "Bangalore",
                  "https://i.pinimg.com/736x/09/ca/88/09ca881b5d86fa27a24c9bc3558706f0.jpg",
                  "From ₹4,199",
                ),
                _buildDestinationCard(
                  "Goa",
                  "https://i.pinimg.com/736x/78/6a/e5/786ae5493f2fdfb3c1269553b3f4897d.jpg",
                  "From ₹3,799",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDestinationCard(String city, String image, String price) {
    return Card(
      margin: const EdgeInsets.only(right: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Container(
        width: 150,
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                image,
                height: 100,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              city,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(
              price,
              style: const TextStyle(color: Colors.deepPurple),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCoinsScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.network(
            "https://cdn-icons-png.flaticon.com/512/3132/3132693.png",
            height: 120,
            color: Colors.deepPurple,
          ),
          const SizedBox(height: 20),
          const Text(
            "You have no MYMONEY Coins yet",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              "Continue shopping to earn MyMoney Coins that you can use for discounts on future purchases.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _currentIndex = 0; // Switch to shopping tab
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: const Text(
              "Start Shopping",
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircleAvatar(
            radius: 50,
            backgroundImage: NetworkImage(
                "https://cdn-icons-png.flaticon.com/512/3135/3135715.png"),
          ),
          const SizedBox(height: 20),
          const Text(
            "Krishna Mishra",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          const Text(
            "user12345@mymoney.com",
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 30),
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 30),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _buildUserDetailRow(Icons.phone, "Mobile", "6232457887"),
                  const Divider(),
                  _buildUserDetailRow(Icons.location_on, "Address", selectedAddress),
                  const Divider(),
                  _buildUserDetailRow(Icons.payment, "UPI ID", "6232457887@pthdfc"),
                  const Divider(),
                  _buildUserDetailRow(Icons.card_membership, "Member Since", "2023"),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              QuickAlert.show(
                context: context,
                type: QuickAlertType.info,
                title: 'Account Settings',
                text: 'No settings available at this time',
                confirmBtnText: 'OK',
                confirmBtnColor: Colors.deepPurple,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: const Text(
              "Account Settings",
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserDetailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.deepPurple),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
              Text(
                value,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text(
          _currentIndex == 0
              ? "MyMoney"
              : _currentIndex == 1
              ? "Travel"
              : _currentIndex == 2
              ? "MyMoney Coins"
              : "Profile",
          style: const TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: _currentIndex == 0
            ? [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => Practice5(cart: cart)),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              setState(() {
                _currentIndex = 3; // Switch to user tab
              });
            },
          ),
        ]
            : null,
      ),
      body: _currentIndex == 0
          ? _buildShoppingScreen()
          : _currentIndex == 1
          ? _buildTravelScreen()
          : _currentIndex == 2
          ? _buildCoinsScreen()
          : _buildUserScreen(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag),
            label: 'Shopping',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.flight),
            label: 'Travel',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.monetization_on),
            label: 'Coins',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'User',
          ),
        ],
      ),
    );
  }
}