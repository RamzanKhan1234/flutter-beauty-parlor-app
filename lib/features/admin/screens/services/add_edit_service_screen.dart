import 'package:flutter/material.dart';
import '../../../../models/service_model.dart';
import '../../../../models/category_model.dart';
import '../../services/admin_service_api.dart';
import '../../services/admin_category_api.dart';

class AddEditServiceScreen extends StatefulWidget {
  final ServiceModel? service;

  const AddEditServiceScreen({super.key, this.service});

  @override
  State<AddEditServiceScreen> createState() => _AddEditServiceScreenState();
}

class _AddEditServiceScreenState extends State<AddEditServiceScreen> {
  final nameCtrl = TextEditingController();
  final priceCtrl = TextEditingController();
  final durationCtrl = TextEditingController();

  String status = 'active';
  int? categoryId;
  bool loading = false;

  late Future<List<CategoryModel>> categoriesFuture;

  @override
  void initState() {
    super.initState();

    categoriesFuture = AdminCategoryApi.all().then(
      (data) => data
          .map<CategoryModel>(
            (e) => CategoryModel.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    );

    if (widget.service != null) {
      nameCtrl.text = widget.service!.name;
      priceCtrl.text = widget.service!.price.toString();
      durationCtrl.text = widget.service!.duration.toString();
      status = widget.service!.status;
      categoryId = widget.service!.categoryId;
    }
  }

  Future<void> save() async {
    if (categoryId == null ||
        nameCtrl.text.trim().isEmpty ||
        priceCtrl.text.trim().isEmpty ||
        durationCtrl.text.trim().isEmpty) {
      return;
    }

    setState(() => loading = true);

    final data = {
      "category_id": categoryId,
      "name": nameCtrl.text.trim(),
      "price": int.parse(priceCtrl.text),
      "duration": int.parse(durationCtrl.text),
      "status": status,
    };

    if (widget.service == null) {
      await AdminServiceApi.create(data);
    } else {
      await AdminServiceApi.update(widget.service!.id, data);
    }

    if (!mounted) return;
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.service != null;

    return Scaffold(
      backgroundColor: const Color(0xffF4F6FB),

      /// 🌟 PREMIUM APPBAR
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: Text(
          isEdit ? "Edit Service" : "Add Service",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 0.8,
          ),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xff8360c3), Color(0xff2ebf91)],
            ),
          ),
        ),
      ),

      body: Center(
        child: FutureBuilder<List<CategoryModel>>(
          future: categoriesFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator();
            }

            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Text("No categories available");
            }

            final categories = snapshot.data!;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Container(
                width: double.infinity,
                constraints: const BoxConstraints(maxWidth: 520),
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(.08),
                      blurRadius: 25,
                      offset: const Offset(0, 14),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// TITLE
                    Text(
                      isEdit ? "Update Service Details" : "Create New Service",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// CATEGORY
                    DropdownButtonFormField<int>(
                      initialValue: categoryId,
                      decoration: _inputDecoration("Category", Icons.category),
                      items: categories
                          .map(
                            (c) => DropdownMenuItem(
                              value: c.id,
                              child: Text(c.name),
                            ),
                          )
                          .toList(),
                      onChanged: (v) => setState(() => categoryId = v),
                    ),

                    const SizedBox(height: 14),

                    /// NAME
                    TextField(
                      controller: nameCtrl,
                      decoration: _inputDecoration(
                        "Service Name",
                        Icons.design_services,
                      ),
                    ),

                    const SizedBox(height: 14),

                    /// PRICE
                    TextField(
                      controller: priceCtrl,
                      keyboardType: TextInputType.number,
                      decoration: _inputDecoration("Price", Icons.attach_money),
                    ),

                    const SizedBox(height: 14),

                    /// DURATION
                    TextField(
                      controller: durationCtrl,
                      keyboardType: TextInputType.number,
                      decoration: _inputDecoration(
                        "Duration (minutes)",
                        Icons.timer,
                      ),
                    ),

                    const SizedBox(height: 14),

                    /// STATUS
                    DropdownButtonFormField<String>(
                      initialValue: status,
                      decoration: _inputDecoration("Status", Icons.toggle_on),
                      items: const [
                        DropdownMenuItem(
                          value: 'active',
                          child: Text("Active"),
                        ),
                        DropdownMenuItem(
                          value: 'inactive',
                          child: Text("Inactive"),
                        ),
                      ],
                      onChanged: (v) => setState(() => status = v!),
                    ),

                    const SizedBox(height: 28),

                    /// SAVE BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: loading ? null : save,
                        style: ElevatedButton.styleFrom(
                          elevation: 5,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: EdgeInsets.zero,
                        ),
                        child: Ink(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Color(0xff8360c3), Color(0xff2ebf91)],
                            ),
                            borderRadius: BorderRadius.all(Radius.circular(30)),
                          ),
                          child: Center(
                            child: loading
                                ? const SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : Text(
                                    isEdit ? "UPDATE SERVICE" : "SAVE SERVICE",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 1,
                                      color: Colors.white,
                                    ),
                                  ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: const Color(0xffF7F9FC),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
    );
  }
}
