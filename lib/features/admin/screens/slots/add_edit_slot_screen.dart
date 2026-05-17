import 'package:flutter/material.dart';
import '../../../../models/slot_model.dart';
import '../../services/admin_slot_api.dart';

class AddEditSlotScreen extends StatefulWidget {
  final SlotModel? slot;

  const AddEditSlotScreen({super.key, this.slot});

  @override
  State<AddEditSlotScreen> createState() => _AddEditSlotScreenState();
}

class _AddEditSlotScreenState extends State<AddEditSlotScreen> {
  final startCtrl = TextEditingController();
  final endCtrl = TextEditingController();
  bool loading = false;

  @override
  void initState() {
    super.initState();
    if (widget.slot != null) {
      startCtrl.text = widget.slot!.startTime;
      endCtrl.text = widget.slot!.endTime;
    }
  }

  Future<void> save() async {
    if (startCtrl.text.trim().isEmpty || endCtrl.text.trim().isEmpty) return;

    setState(() => loading = true);

    if (widget.slot == null) {
      await AdminSlotApi.create(
        startTime: startCtrl.text.trim(),
        endTime: endCtrl.text.trim(),
      );
    } else {
      await AdminSlotApi.update(
        id: widget.slot!.id,
        startTime: startCtrl.text.trim(),
        endTime: endCtrl.text.trim(),
      );
    }

    if (!mounted) return;
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.slot != null;

    return Scaffold(
      backgroundColor: const Color(0xffF4F6FB),

      /// 🌟 PREMIUM APPBAR
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: Text(
          isEdit ? "Edit Slot" : "Add Slot",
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
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Container(
            width: double.infinity,
            constraints: const BoxConstraints(maxWidth: 480),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(26),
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
                  isEdit ? "Update Time Slot" : "Create New Time Slot",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 22),

                /// START TIME
                TextField(
                  controller: startCtrl,
                  decoration: _inputDecoration(
                    "Start Time",
                    Icons.schedule,
                    "e.g. 10:00",
                  ),
                ),

                const SizedBox(height: 16),

                /// END TIME
                TextField(
                  controller: endCtrl,
                  decoration: _inputDecoration(
                    "End Time",
                    Icons.schedule_outlined,
                    "e.g. 10:30",
                  ),
                ),

                const SizedBox(height: 30),

                /// SAVE BUTTON
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton(
                    onPressed: loading ? null : save,
                    style: ElevatedButton.styleFrom(
                      elevation: 6,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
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
                                width: 26,
                                height: 26,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: Colors.white,
                                ),
                              )
                            : Text(
                                isEdit ? "UPDATE SLOT" : "SAVE SLOT",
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
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon, String hint) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: const Color(0xffF7F9FC),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide.none,
      ),
    );
  }
}
