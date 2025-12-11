import 'package:flutter/material.dart';
import '../viewmodels/product_viewmodel.dart';
import 'product_form_view.dart';

class ProductListView extends StatefulWidget {
  const ProductListView({super.key});

  @override
  State<ProductListView> createState() => _ProductListViewState();
}

class _ProductListViewState extends State<ProductListView> {
  final ProductViewModel vm = ProductViewModel();

  @override
  void initState() {
    super.initState();
    // Carga inicial solamente
    vm.fetchProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Productos")),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          // NAVEGACIÓN PARA CREAR
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => ProductFormView(vm: vm)),
          );
          // ELIMINADO: if (result == true) vm.fetchProducts();
          // El ViewModel ya actualizó la lista localmente en 'addProduct'
        },
        child: const Icon(Icons.add),
      ),
      body: AnimatedBuilder(
        animation: vm,
        builder: (context, _) {
          if (vm.loading) return const Center(child: CircularProgressIndicator());
          if (vm.products.isEmpty) return const Center(child: Text("No hay productos"));

          return ListView.builder(
            itemCount: vm.products.length,
            itemBuilder: (_, i) {
              final p = vm.products[i];
              return ListTile(
                // Agregué un control de error por si la imagen viene vacía o rota
                leading: p.image.isNotEmpty
                    ? Image.network(
                  p.image,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                  errorBuilder: (c, o, s) => const Icon(Icons.image_not_supported),
                )
                    : const Icon(Icons.image),
                title: Text(p.title),
                subtitle: Text("\$${p.price}"),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () async {
                        // NAVEGACIÓN PARA EDITAR
                        await Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => ProductFormView(vm: vm, product: p)),
                        );
                        // ELIMINADO: if (result == true) vm.fetchProducts();
                        // El ViewModel ya actualizó la lista localmente en 'editProduct'
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => vm.removeProduct(p.id!),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}