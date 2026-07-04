import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/product_provider.dart';
import '../widgets/product_card.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_widget.dart';
import 'product_detail_screen.dart';
import 'product_form_screen.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ProductProvider>(context, listen: false).fetchProducts();
    });
  }

  void _deleteProduct(int id) async {
    final scaffoldMessenger = ScaffoldMessenger.of(context);
    try {
      final confirm = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('¿Eliminar producto?'),
          content: const Text('Esta acción no se puede deshacer.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('Eliminar', style: TextStyle(color: Colors.red)),
            ),
          ],
        ),
      );

      if (confirm == true) {
        await Provider.of<ProductProvider>(context, listen: false).deleteProduct(id);
        scaffoldMessenger.showSnackBar(const SnackBar(content: Text('Producto eliminado')));
      }
    } catch (e) {
      scaffoldMessenger.showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tienda Anita - Productos'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => Provider.of<ProductProvider>(context, listen: false).fetchProducts(),
          )
        ],
      ),
      body: Consumer<ProductProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) return const LoadingWidget();
          if (provider.error.isNotEmpty) return CustomErrorWidget(message: provider.error);

          return ListView.builder(
            itemCount: provider.products.length,
            itemBuilder: (ctx, i) => ProductCard(
              product: provider.products[i],
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => ProductDetailScreen(productId: provider.products[i].id),
                ),
              ),
              onDelete: () => _deleteProduct(provider.products[i].id),
              onEdit: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => ProductFormScreen(product: provider.products[i]),
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const ProductFormScreen()),
        ),
        tooltip: 'Agregar Producto',
        child: const Icon(Icons.add),
      ),
    );
  }
}
