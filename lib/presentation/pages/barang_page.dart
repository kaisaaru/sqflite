// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:sqflite_app/model/barang.dart';
import 'package:sqflite_app/presentation/controller/barang_controller.dart';

class BarangPage extends StatelessWidget {
  const BarangPage({super.key});

  void _showFormDialog(
    BuildContext context,
    BarangController controller, {
    Barang? barang,
  }) {
    final isEdit = barang != null;
    final formKey = GlobalKey<FormState>();
    final namaController = TextEditingController(text: barang?.nama ?? '');
    final hargaController = TextEditingController(
      text: barang != null ? barang.harga.toString() : '',
    );
    final stokController = TextEditingController(
      text: barang != null ? barang.stok.toString() : '',
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isEdit ? "Edit Barang" : "Tambah Barang"),
        content: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: namaController,
                  decoration: const InputDecoration(labelText: "Nama Barang"),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Nama wajib diisi";
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: hargaController,
                  decoration: const InputDecoration(labelText: "Harga"),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  validator: (value) {
                    if (value == null || int.tryParse(value.trim()) == null) {
                      return "Harga harus berupa angka";
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: stokController,
                  decoration: const InputDecoration(labelText: "Stok"),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  validator: (value) {
                    if (value == null || int.tryParse(value.trim()) == null) {
                      return "Stok harus berupa angka";
                    }
                    return null;
                  },
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () {
              if (!formKey.currentState!.validate()) return;

              final data = Barang(
                id: barang?.id,
                nama: namaController.text.trim(),
                harga: int.parse(hargaController.text.trim()),
                stok: int.parse(stokController.text.trim()),
              );

              if (isEdit) {
                controller.updateBarang(data);
              } else {
                controller.tambahBarang(data);
              }

              Navigator.of(context).pop();
            },
            child: Text(isEdit ? "Simpan" : "Tambah"),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(
    BuildContext context,
    BarangController controller,
    Barang barang,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Hapus Barang"),
        content: Text("Yakin ingin menghapus '${barang.nama}'?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              if (barang.id != null) {
                controller.hapusBarang(barang.id!);
              }
              Navigator.of(context).pop();
            },
            child: const Text("Hapus", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BarangController>();
    return Scaffold(
      appBar: AppBar(title: const Text("Barang Home")),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              "Daftar Barang",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Obx(() {
              if (controller.listBarang.isEmpty) {
                return const Center(child: Text("Belum ada data"));
              }

              return ListView.builder(
                itemCount: controller.listBarang.length,
                itemBuilder: (context, index) {
                  final barang = controller.listBarang[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    child: ListTile(
                      title: Text(barang.nama),
                      subtitle: Text(
                        "Harga: Rp ${barang.harga} | Stok: ${barang.stok}",
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.blue),
                            onPressed: () => _showFormDialog(
                              context,
                              controller,
                              barang: barang,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _showDeleteDialog(
                              context,
                              controller,
                              barang,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showFormDialog(context, controller),
        child: const Icon(Icons.add),
      ),
    );
  }
}
