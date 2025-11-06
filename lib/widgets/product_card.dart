import 'package:flutter/material.dart';

// 1. This is a simple StatelessWidget
class ProductCard extends StatelessWidget {

  // 2. We'll require the data we need to display
  final String productName;
  final double price;
  final String imageUrl;

  // 3. The constructor takes this data
  const ProductCard({
    super.key,
    required this.productName,
    required this.price,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    // The UI will go here next
    return Container(); // Placeholder
  }
}

@override
Widget build(BuildContext context) {
  // 1. A Card widget gives us a nice shadow and rounded corners
  return Card(
    elevation: 3,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // 2. This is for the Image
        Expanded(
          child: Image.network(
            imageUrl, // 3. This loads the image from the URL!
            fit: BoxFit.cover, // 4. This makes the image fill its box

            // 5. Show a loading spinner while the image downloads
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return const Center(child: CircularProgressIndicator());
            },

            // 6. Show an error icon if the URL is bad
            errorBuilder: (context, error, stackTrace) {
              return const Center(
                child: Icon(Icons.broken_image, size: 40, color: Colors.grey),
              );
            },
          ),
        ),

        // 7. A container for the text, with padding
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 8. The Product Name
              Text(
                productName,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                maxLines: 1, // 9. Only one line
                overflow: TextOverflow.ellipsis, // 10. Show "..." if too long
              ),
              const SizedBox(height: 4),

              // 11. The Price
              Text(
                // 12. Format the number to 2 decimal places
                '₱${price.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[700],
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

@override
Widget build(BuildContext context) {
  // 1. Wrap the Card in an InkWell widget
  return InkWell(
    onTap: onTap, // 2. Call the function we passed in
    child: Card(
      elevation: 3,
      child: Column(
        // 3. The rest of your Column code is UNCHANGED
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ... (Expanded Image.network, Padding, Text, etc.)
        ],
      ),
    ),
  );
}

@override
Widget build(BuildContext context) {

  // 1. Extract data from the map for easier use
  final String name = productData['name'];
  final String description = productData['description'];
  final String imageUrl = productData['imageUrl'];
  final double price = productData['price'];

  // 2. The main screen widget
  return Scaffold(
    appBar: AppBar(
      // 3. Show the product name in the top bar
      title: Text(name),
    ),
    // 4. This allows scrolling if the description is very long
    body: SingleChildScrollView(
      child: Column(
        // 5. Make children fill the width
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [

          // 6. The large product image
          Image.network(
            imageUrl,
            height: 300, // Give it a fixed height
            fit: BoxFit.cover, // Make it fill the space
            // 7. Add the same loading/error builders as the card
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return const SizedBox(
                height: 300,
                child: Center(child: CircularProgressIndicator()),
              );
            },
            errorBuilder: (context, error, stackTrace) {
              return const SizedBox(
                height: 300,
                child: Center(child: Icon(Icons.broken_image, size: 100)),
              );
            },
          ),

          // 8. A Padding widget to contain all the text
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // 9. Product Name (large font)
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),

                // 10. Price (large font, different color)
                Text(
                  '₱${price.toStringAsFixed(2)}',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: Colors.deepPurple,
                  ),
                ),
                const SizedBox(height: 16),

                // 11. A horizontal dividing line
                const Divider(thickness: 1),
                const SizedBox(height: 16),

                // 12. The full description
                Text(
                  'About this item',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.5, // Adds line spacing for readability
                  ),
                ),
                const SizedBox(height: 30),

                // 13. The "Add to Cart" button (UI ONLY)
                // It doesn't do anything... yet.
                ElevatedButton.icon(
                  onPressed: () {
                    // We will add logic here in Module 8
                    print('Product ID to add: $productId');
                  },
                  icon: const Icon(Icons.shopping_cart_outlined),
                  label: const Text('Add to Cart'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    textStyle: const TextStyle(fontSize: 18),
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

