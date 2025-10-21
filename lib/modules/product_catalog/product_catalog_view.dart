import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // untuk format angka

class ProductCatalogView extends StatefulWidget {
  const ProductCatalogView({super.key});

  @override
  State<ProductCatalogView> createState() => _ProductCatalogViewState();
}

class _ProductCatalogViewState extends State<ProductCatalogView> {
  final List<Map<String, dynamic>> _products = [
    {'name': 'VGA RTX 4060', 'price': 6000000},
    {'name': 'RAM G.Skill TridentZ 16GB DDR4', 'price': 1450000},
    {'name': 'SSD Samsung 980 1TB', 'price': 1250000},
    {'name': 'PSU Corsair 650W', 'price': 1200000},
    {'name': 'Casing LianLi Mesh', 'price': 1000000},
    {'name': 'Motherboard B550M', 'price': 2200000},
    {'name': 'CPU Ryzen 5 5600', 'price': 2750000},
    {'name': 'Monitor ASUS 24"', 'price': 1900000},
  ];

  final NumberFormat _currencyFormat =
      NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

  double _spacing = 8.0;
  double _scaleFactor = 1.0;
  int? _selectedIndex;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;

    int crossAxisCount = 2;
    if (screenWidth > 800) {
      crossAxisCount = 4;
    } else if (screenWidth > 600) {
      crossAxisCount = 3;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog Komponen PC'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeOutCubic,
              padding: EdgeInsets.all(_spacing),
              child: GridView.builder(
                physics: const BouncingScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: _spacing,
                  mainAxisSpacing: _spacing,
                  childAspectRatio: 1 / _scaleFactor,
                ),
                itemCount: _products.length,
                itemBuilder: (context, index) {
                  final product = _products[index];
                  final isSelected = _selectedIndex == index;

                  return GestureDetector(
                    onTap: () => setState(() {
                      _selectedIndex = isSelected ? null : index;
                    }),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 350),
                      curve: Curves.easeInOut,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? theme.colorScheme.primary.withOpacity(0.85)
                            : theme.colorScheme.primaryContainer.withOpacity(0.8),
                        borderRadius: BorderRadius.circular(isSelected ? 24 : 12),
                        boxShadow: [
                          BoxShadow(
                            color: theme.shadowColor.withOpacity(isSelected ? 0.4 : 0.2),
                            blurRadius: isSelected ? 12 : 6,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.computer_rounded,
                            color: isSelected
                                ? theme.colorScheme.onPrimary
                                : theme.colorScheme.primary,
                            size: isSelected ? 42 : 36,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            product['name'],
                            textAlign: TextAlign.center,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: isSelected
                                  ? theme.colorScheme.onPrimary
                                  : theme.colorScheme.onPrimaryContainer,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            _currencyFormat.format(product['price']),
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: isSelected
                                  ? theme.colorScheme.onPrimary
                                  : theme.colorScheme.secondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: theme.dividerColor)),
            ),
            child: Column(
              children: [
                Text('Atur jarak antar item: ${_spacing.toStringAsFixed(1)}'),
                Slider(
                  min: 4,
                  max: 32,
                  value: _spacing,
                  onChanged: (val) => setState(() => _spacing = val),
                ),
                const SizedBox(height: 6),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary,
                    foregroundColor: theme.colorScheme.onPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    setState(() {
                      _scaleFactor = _scaleFactor == 1.0 ? 1.2 : 1.0;
                    });
                  },
                  icon: const Icon(Icons.aspect_ratio_rounded),
                  label: const Text('Ubah Skala Produk'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
