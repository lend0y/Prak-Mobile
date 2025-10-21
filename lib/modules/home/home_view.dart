import 'package:flutter/material.dart';
import '../../widgets/menu_card.dart';
import '../product_catalog/product_catalog_view.dart';
import '../product_catalog/product_catalog_layoutbuilder_view.dart';

class HomeView extends StatelessWidget {
  final VoidCallback onToggleTheme;
  const HomeView({super.key, required this.onToggleTheme});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Beranda'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: onToggleTheme,
            icon: Icon(
              theme.brightness == Brightness.dark
                  ? Icons.wb_sunny_rounded
                  : Icons.dark_mode_rounded,
            ),
            tooltip: 'Ganti Tema',
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(Icons.storefront_rounded,
                        size: 60, color: theme.colorScheme.primary),
                    const SizedBox(height: 12),
                    Text(
                      'Selamat Datang',
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Aplikasi Katalog Produk Dinamis\nResponsif dan mendukung mode terang/gelap.',
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium?.copyWith(
                        color: theme.hintColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Menu utama
            MenuCard(
              icon: Icons.grid_view_rounded,
              title: 'Katalog Produk',
              subtitle: 'Grid responsif dengan animasi interaktif',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProductCatalogView()),
                );
              },
            ),
            const SizedBox(height: 12),
            MenuCard(
              icon: Icons.view_quilt_rounded,
              title: 'Katalog (LayoutBuilder)',
              subtitle: 'Implementasi alternatif menggunakan LayoutBuilder',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProductCatalogLayoutBuilderView()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
