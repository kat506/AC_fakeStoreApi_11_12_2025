import 'package:flutter/material.dart';
import '../models/product.dart';
import '../viewmodels/product_viewmodel.dart';

class ProductFormView extends StatefulWidget {
  final Product? product;
  final ProductViewModel vm;

  const ProductFormView({super.key, this.product, required this.vm});

  @override
  State<ProductFormView> createState() => _ProductFormViewState();
}

class _ProductFormViewState extends State<ProductFormView> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController titleC;
  late TextEditingController priceC;
  late TextEditingController descC;
  late TextEditingController imgC;

  @override
  void initState() {
    super.initState();
    titleC = TextEditingController(text: widget.product?.title ?? "");
    priceC = TextEditingController(text: widget.product?.price.toString() ?? "");
    descC = TextEditingController(text: widget.product?.description ?? "");
    imgC = TextEditingController(text: widget.product?.image ?? "");
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final product = Product(
      id: widget.product?.id,
      title: titleC.text,
      price: double.tryParse(priceC.text) ?? 0,
      description: descC.text,
      image: imgC.text,
    );

    try {
      if (widget.product == null) {
        await widget.vm.addProduct(product);
      } else {
        await widget.vm.editProduct(product);
      }

      Navigator.pop(context, true);
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.product != null;

    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? "Editar Producto" : "Nuevo Producto")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: titleC,
                decoration: const InputDecoration(labelText: "Título"),
                validator: (v) => v!.isEmpty ? "Requerido" : null,
              ),
              TextFormField(
                controller: priceC,
                decoration: const InputDecoration(labelText: "Precio"),
                keyboardType: TextInputType.number,
                validator: (v) => v!.isEmpty ? "Requerido" : null,
              ),
              TextFormField(
                controller: descC,
                decoration: const InputDecoration(labelText: "Descripción"),
              ),
              TextFormField(
                controller: imgC,
                decoration: const InputDecoration(labelText: "URL Imagen"),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _save,
                child: Text(isEditing ? "Guardar cambios" : "Crear"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
