import 'package:flutter/material.dart';
import '../../../../models/slot_model.dart';
import '../../services/admin_slot_api.dart';
import 'add_edit_slot_screen.dart';

class AdminSlotsScreen extends StatefulWidget {
  const AdminSlotsScreen({super.key});

  @override
  State<AdminSlotsScreen> createState() => _AdminSlotsScreenState();
}

class _AdminSlotsScreenState extends State<AdminSlotsScreen> {
  late Future<List<SlotModel>> _future;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    _future = AdminSlotApi.all().then(
      (data) => data
          .map<SlotModel>((e) => SlotModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Future<void> _deleteSlot(int id) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          "Delete Slot",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: const Text("Are you sure you want to delete this time slot?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            onPressed: () => Navigator.pop(context, true),
            child: const Text("Delete"),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await AdminSlotApi.delete(id);
      setState(_load);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F6FB),

      /// 🌟 APPBAR
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Time Slots",
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 0.8),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xff8360c3), Color(0xff2ebf91)],
            ),
          ),
        ),
      ),

      /// ➕ ADD SLOT
      floatingActionButton: FloatingActionButton.extended(
        elevation: 6,
        backgroundColor: const Color(0xff2ebf91),
        icon: const Icon(Icons.add),
        label: const Text(
          "Add Slot",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        onPressed: () async {
          final res = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddEditSlotScreen()),
          );
          if (res == true) setState(_load);
        },
      ),

      body: FutureBuilder<List<SlotModel>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                snapshot.error.toString(),
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          final list = snapshot.data ?? [];

          if (list.isEmpty) {
            return const Center(
              child: Text(
                "No time slots available",
                style: TextStyle(fontSize: 16),
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async => setState(_load),
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: list.length,
              itemBuilder: (_, i) {
                final slot = list[i];

                return Container(
                  margin: const EdgeInsets.only(bottom: 18),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(.08),
                        blurRadius: 24,
                        offset: const Offset(0, 14),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      children: [
                        /// ✅ LEFT SIDE (FULLY OVERFLOW SAFE)
                        Expanded(
                          child: Row(
                            children: [
                              Container(
                                width: 48,
                                height: 48,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0xff8360c3),
                                      Color(0xff2ebf91),
                                    ],
                                  ),
                                ),
                                child: const Icon(
                                  Icons.schedule,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(width: 14),

                              /// 🔥 THIS Expanded FIXES THE OVERFLOW
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Time Slot",
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      "${slot.startTime} - ${slot.endTime}",
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        /// RIGHT ACTIONS (FIXED WIDTH)
                        Row(
                          children: [
                            IconButton(
                              tooltip: "Edit",
                              icon: const Icon(
                                Icons.edit,
                                color: Color(0xff2ebf91),
                              ),
                              onPressed: () async {
                                final res = await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        AddEditSlotScreen(slot: slot),
                                  ),
                                );
                                if (res == true) setState(_load);
                              },
                            ),
                            IconButton(
                              tooltip: "Delete",
                              icon: const Icon(
                                Icons.delete,
                                color: Colors.redAccent,
                              ),
                              onPressed: () => _deleteSlot(slot.id),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
