import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/app_colors.dart';
import 'package:easy_localization/easy_localization.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<String> featuredImages = [
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRlndpwDalSNF8TzBG6T7kGv73l0IOReNJpKw&s',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQpP-oIpAQFjRMw9H7fQjMjhgC-jHIatlENFg&s',
    'https://via.placeholder.com/350x150/33FF57/FFFFFF',
  ];

  final List<Map<String, String>> products = [
    {
      'nameKey': 'products.smartWatch',
      'image':
          'https://images.priceoye.pk/y8-ultra-smart-watch-pakistan-priceoye-q9bta.jpg',
    },
    {
      'nameKey': 'products.headphones',
      'image':
          'https://cdns3.thecosmicbyte.com/wp-content/uploads/white-bg-2.jpg.webp',
    },
    {
      'nameKey': 'products.shoes',
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT1vTF_S_CJyabfStyc91b3mw885pawvGHa9Q&s',
    },
    {
      'nameKey': 'products.backpack',
      'image':
          'https://www.matein.com/cdn/shop/products/6391ace427ade714b70fb966024ae804.jpg?v=1599661645',
    },
  ];

  final List<Map<String, String>> hotOffers = [
    {
      'descKey': 'offers.smartWatchOffer',
      'image':
          'https://images.priceoye.pk/y8-ultra-smart-watch-pakistan-priceoye-q9bta.jpg',
    },
    {
      'descKey': 'offers.headphonesOffer',
      'image':
          'https://cdns3.thecosmicbyte.com/wp-content/uploads/white-bg-2.jpg.webp',
    },
    {
      'descKey': 'offers.shoesOffer',
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT1vTF_S_CJyabfStyc91b3mw885pawvGHa9Q&s',
    },
    {
      'descKey': 'offers.backpackOffer',
      'image':
          'https://www.matein.com/cdn/shop/products/6391ace427ade714b70fb966024ae804.jpg?v=1599661645',
    },
    {
      'descKey': 'offers.accessoriesOffer',
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRpwWDArEVb2auPIiWUW3pHax_08uqJm-1HCQ&s',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'ourProducts'.tr(),
          style: const TextStyle(
            fontFamily: 'Suwannaphum',
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppColors.primaryColor,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FeaturedProducts(featuredImages: featuredImages),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: ProductGrid(products: products),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'hotOffers'.tr(),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            HotOffers(hotOffers: hotOffers),
          ],
        ),
      ),
    );
  }
}

class FeaturedProducts extends StatelessWidget {
  final List<String> featuredImages;
  const FeaturedProducts({super.key, required this.featuredImages});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: PageView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: featuredImages.length,
        itemBuilder: (context, index) {
          return Image.network(featuredImages[index], fit: BoxFit.cover);
        },
      ),
    );
  }
}

class ProductGrid extends StatelessWidget {
  final List<Map<String, String>> products;
  const ProductGrid({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: products.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemBuilder: (context, index) {
        return Card(
          elevation: 2,
          child: Column(
            children: [
              Expanded(
                child: Image.network(
                  products[index]['image']!,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 8),
              Text(products[index]['nameKey']!.tr()),
              IconButton(
                icon: const Icon(Icons.add_shopping_cart),
                onPressed: () {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('itemAdded'.tr())));
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class HotOffers extends StatelessWidget {
  final List<Map<String, String>> hotOffers;
  const HotOffers({super.key, required this.hotOffers});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: hotOffers.length,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            children: [
              Image.network(
                hotOffers[index]['image']!,
                width: 100,
                height: 100,
                fit: BoxFit.cover,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  hotOffers[index]['descKey']!.tr(),
                  style: const TextStyle(fontSize: 14),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
