import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_app_product/models/product_model.dart';
import 'package:mobile_app_product/view_model/product_view_model.dart';
import 'package:mobile_app_product/views/widgets/custom_dropdown_widget.dart';
import 'package:mobile_app_product/views/widgets/custom_text_input_widget.dart';
import 'package:provider/provider.dart';

class ProductAddPage extends StatefulWidget {
  const ProductAddPage({super.key});

  @override
  State<ProductAddPage> createState() => _ProductAddPageState();
}

class _ProductAddPageState extends State<ProductAddPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  final _priceController = TextEditingController();
  final _stockController = TextEditingController();
  final _thinningCountController = TextEditingController();
  String _selectedCategory = '';
  String _selectedSuffix = '';
  bool _status = false;

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    _priceController.dispose();
    _stockController.dispose();
    _thinningCountController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final product = ProductModel(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: _nameController.text.trim(),
      category: _selectedCategory.isEmpty ? null : _selectedCategory,
      description: _descController.text.trim(),
      price: double.tryParse(_priceController.text.trim()) ?? 0.0,
      stock: int.tryParse(_stockController.text.trim()) ?? 0,
      suffix: _selectedSuffix.isEmpty ? null : _selectedSuffix,
      status: _status,
      thinningCount: _status
          ? int.tryParse(_thinningCountController.text.trim()) ?? 0
          : 0,
      image: const <String>[],
    );

    await context.read<ProductViewModel>().addProduct(
          product,
          onSuccess: () {
            if (!mounted) {
              return;
            }
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text('Berhasil menambahkan data'),
                duration: const Duration(seconds: 1),
                backgroundColor: Theme.of(context).colorScheme.primary,
              ),
            );
            context.pop();
          },
          onError: () {
            if (!mounted) {
              return;
            }
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text('Gagal menambahkan data'),
                duration: const Duration(seconds: 1),
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
            );
          },
        );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLoading = context.watch<ProductViewModel>().loadingOnCreate;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
            onPressed: () {
              context.pop();
            },
            icon: const Icon(Icons.arrow_back_ios_new),
            visualDensity: VisualDensity.compact,
        ),
        title: const Text(
          'Tambah Produk',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: SafeArea(
        child: ColoredBox(
          color: theme.colorScheme.surfaceBright, // pilih warna yang kamu mau
          child: Container(
            margin: const EdgeInsets.only(top: 8),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              // borderRadius: BorderRadius.circular(16),
              // border: Border.all(color: theme.colorScheme.outlineVariant),
              boxShadow: [
                BoxShadow(
                  color: theme.colorScheme.shadow.withOpacity(0.05),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tambah Produk',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Masukkan detail produk untuk menambahkannya ke inventaris.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurface.withOpacity(0.6),
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: SingleChildScrollView(
                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          CustomTextInputWidget(
                            controller: _nameController,
                            titleText: 'Nama Produk',
                            isRequired: true,
                            hintText: 'Masukkan Nama',
                            validator: (value) {
                              if (value!.trim().isEmpty) {
                                return 'Masukkan nama produk';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 20),
                          CustomDropdownWidget<String>(
                            items: const [
                              DropdownMenuItem(value: '', child: Text('Pilih Kategori')),
                              DropdownMenuItem(value: 'Kategori 1', child: Text('Kategori 1')),
                              DropdownMenuItem(value: 'Kategori 2', child: Text('Kategori 2')),
                              DropdownMenuItem(value: 'Kategori 3', child: Text('Kategori 3')),
                            ],
                            titleText: 'Kategori',
                            value: _selectedCategory,
                            isRequired: true,
                            onChanged: (value) => setState(() => _selectedCategory = value ?? ''),
                            validator: (value) {
                              if (value == '') {
                                return 'Harap pilih kategori';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 20),
                          CustomTextInputWidget(
                            controller: _descController,
                            titleText: 'Deskripsi Produk',
                            isRequired: true,
                            hintText: 'Masukkan deskripsi produk',
                            maxLines: 3,
                            validator: (value) {
                              if (value!.trim().isEmpty) {
                                return 'Harap masukkan deskripsi';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 20),
                          CustomTextInputWidget(
                            controller: _priceController,
                            titleText: 'Harga Satuan',
                            isRequired: true,
                            keyboardType: TextInputType.number,
                            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                            hintText: 'Masukkan Harga',
                            validator: (value) {
                              if (value!.trim().isEmpty) {
                                return 'Harap masukkan harga';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 20),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Expanded(
                                child: CustomTextInputWidget(
                                  controller: _stockController,
                                  titleText: 'Stok',
                                  isRequired: true,
                                  keyboardType: TextInputType.number,
                                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                  hintText: 'Masukkan Stok',
                                  validator: (value) {
                                    if (value!.trim().isEmpty) {
                                      return 'Harap masukkan stok';
                                    }
                                    return null;
                                  },
                                ),
                              ),
                              const SizedBox(width: 8),
                              SizedBox(
                                width: 120,
                                child: CustomDropdownWidget<String>(
                                  items: const [
                                    DropdownMenuItem(value: '', child: Text('Satuan')),
                                    DropdownMenuItem(value: 'Satuan 1', child: Text('Satuan 1')),
                                    DropdownMenuItem(value: 'Satuan 2', child: Text('Satuan 2')),
                                    DropdownMenuItem(value: 'Satuan 3', child: Text('Satuan 3')),
                                  ],
                                  // titleText: 'Satuan',
                                  value: _selectedSuffix,
                                  isRequired: true,
                                  onChanged: (value) => setState(() => _selectedSuffix = value ?? ''),
                                  validator: (value) {
                                    if (value == '') {
                                      return 'Harap pilih satuan';
                                    } 
                                    return null;
                                  }
                                ),
                              )
                            ],
                          ),
                          const SizedBox(height: 20),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                            decoration: BoxDecoration(
                              color: Colors.transparent,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: theme.colorScheme.outlineVariant),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Status Produk',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  )
                                ),
                                const SizedBox(height: 4),
                                const Text(
                                  'Sistem akan menandai produk sebagai “Menipis” secara otomatis jika stoknya mendekati habis.',
                                  style: TextStyle(
                                    color: Color(0xFFBDBDBD),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                Row(
                                  children: [
                                    const Text('Nonaktif'),
                                    const SizedBox(width: 8),
                                    Switch(
                                      value: _status,
                                      activeColor: Color(0xFFFF7900),
                                      onChanged: (value) {
                                        setState(() {
                                          _status = value;
                                        });
                                      },
                                    )
                                  ],
                                )
                              ]
                            ),
                          ),
                          if (_status) ...[
                            const SizedBox(height: 20),
                            CustomTextInputWidget(
                              controller: _thinningCountController,
                              titleText: 'Produk Menipis',
                              isRequired: true,
                              keyboardType: TextInputType.number,
                              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                              hintText: '0',
                              suffixIcon: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Container(
                                    color: theme.colorScheme.outlineVariant,
                                    width: 1,
                                    height: 50,
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                                    child: Text('$_selectedSuffix', style: TextStyle(color: Colors.black),),
                                  ),
                                ],
                              ),
                              validator: (value) {
                                if (value!.trim().isEmpty) {
                                  return 'Harap masukkan stok';
                                }
                                return null;
                              },
                            ),
                          ],
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton(
                        onPressed: () {
                          context.pop();
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                            side: BorderSide(
                              color: theme.colorScheme.outlineVariant,
                            ),
                          ),
                        ),
                        child: Text('Batal'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: FilledButton(
                        onPressed: isLoading ? null : _submit,
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFFFF7A00),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: isLoading
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor:
                                      AlwaysStoppedAnimation<Color>(Colors.white),
                                ),
                              )
                            : const Text('Tambah'),
                      ),
                    ),
                  ],
                ),
              ],
          ),
          )
        ),
      ),
    );
  }
}
