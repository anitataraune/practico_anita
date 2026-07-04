import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/product_provider.dart';
import '../utils/validators.dart';

class ProductFormScreen extends StatefulWidget {
  final Product? product;

  const ProductFormScreen({super.key, this.product});

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _priceController;
  late TextEditingController _descriptionController;
  late TextEditingController _categoryIdController;
  late TextEditingController _imageController;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.product?.title ?? '');
    _priceController = TextEditingController(text: widget.product?.price.toString() ?? '');
    _descriptionController = TextEditingController(text: widget.product?.description ?? '');
    _categoryIdController = TextEditingController(text: widget.product?.category.id.toString() ?? '1');
    _imageController = TextEditingController(
        text: (widget.product?.images.isNotEmpty ?? false) 
            ? widget.product!.images[0] 
            : 'https://i.imgur.com/QkIa5tT.jpeg');
  }

  @override
  void dispose() {
    _titleController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    _categoryIdController.dispose();
    _imageController.dispose();
    super.dispose();
  }

  Future<void> _saveForm() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);
    
    final scaffoldMessenger = ScaffoldMessenger.of(context);
    final provider = Provider.of<ProductProvider>(context, listen: false);

    try {
      if (widget.product == null) {
        // CREAR
        final newProduct = Product(
          id: 0,
          title: _titleController.text,
          price: double.parse(_priceController.text),
          description: _descriptionController.text,
          images: [_imageController.text],
          category: CategoryModel(
            id: int.parse(_categoryIdController.text),
            name: '',
            image: '',
          ),
        );
        await provider.addProduct(newProduct);
        scaffoldMessenger.showSnackBar(const SnackBar(content: Text('Producto creado con éxito')));
      } else {
        // ACTUALIZAR
        // Enviamos un mapa con los campos a actualizar. 
        // Nota: La API de Platzi a veces falla si el ID es muy alto (productos creados manualmente)
        final Map<String, dynamic> updateData = {
          "title": _titleController.text,
          "price": double.parse(_priceController.text),
          "description": _descriptionController.text,
          "images": [_imageController.text],
        };
        
        await provider.updateProduct(widget.product!.id, updateData);
        scaffoldMessenger.showSnackBar(const SnackBar(content: Text('Producto actualizado con éxito')));
      }
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      // Si falla la API (común con productos "fake" nuevos), mostramos el error
      scaffoldMessenger.showSnackBar(
        SnackBar(
          content: Text('Error: $e. (Nota: Los productos creados recientemente pueden no ser editables por la API)'),
          duration: const Duration(seconds: 5),
        )
      );
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.product == null ? 'Nuevo Producto' : 'Editar Producto'),
      ),
      body: _isSubmitting 
        ? const Center(child: CircularProgressIndicator())
        : Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    TextFormField(
                      controller: _titleController,
                      decoration: const InputDecoration(labelText: 'Título del Producto', border: OutlineInputBorder()),
                      validator: Validators.validateRequired,
                    ),
                    const SizedBox(height: 15),
                    TextFormField(
                      controller: _priceController,
                      decoration: const InputDecoration(labelText: 'Precio (Bs)', border: OutlineInputBorder()),
                      keyboardType: TextInputType.number,
                      validator: Validators.validatePrice,
                    ),
                    const SizedBox(height: 15),
                    TextFormField(
                      controller: _categoryIdController,
                      decoration: const InputDecoration(labelText: 'ID de Categoría (1-5)', border: OutlineInputBorder()),
                      keyboardType: TextInputType.number,
                      enabled: widget.product == null, // Solo se elige al crear
                      validator: Validators.validateRequired,
                    ),
                    const SizedBox(height: 15),
                    TextFormField(
                      controller: _descriptionController,
                      decoration: const InputDecoration(labelText: 'Descripción', border: OutlineInputBorder()),
                      maxLines: 3,
                      validator: Validators.validateRequired,
                    ),
                    const SizedBox(height: 15),
                    TextFormField(
                      controller: _imageController,
                      decoration: const InputDecoration(labelText: 'URL de Imagen', border: OutlineInputBorder()),
                      validator: Validators.validateRequired,
                    ),
                    const SizedBox(height: 30),
                    ElevatedButton(
                      onPressed: _saveForm,
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size.fromHeight(55),
                        backgroundColor: Colors.deepPurple,
                        foregroundColor: Colors.white,
                      ),
                      child: Text(widget.product == null ? 'CREAR PRODUCTO' : 'ACTUALIZAR PRODUCTO'),
                    ),
                  ],
                ),
              ),
            ),
          ),
    );
  }
}
