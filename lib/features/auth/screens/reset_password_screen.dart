// import 'package:beauty_palor_app/features/auth/services/auth_api_service.dart';
// import 'package:flutter/material.dart';

// class ResetPasswordScreen extends StatefulWidget {
//   final String email;
//   final String token;

//   const ResetPasswordScreen({
//     super.key,
//     required this.email,
//     required this.token,
//   });

//   @override
//   State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
// }

// class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
//   final passCtrl = TextEditingController();
//   bool loading = false;

//   Future<void> submit() async {
//     if (passCtrl.text.length < 6) return;

//     setState(() => loading = true);

//     try {
//       await AuthApiService.resetPassword(
//         email: widget.email,
//         token: widget.token,
//         password: passCtrl.text,
//       );

//       if (!mounted) return;

//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Password reset successfully")),
//       );

//       Navigator.pop(context);
//     } catch (e) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text(e.toString())));
//     }

//     setState(() => loading = false);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Reset Password")),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             Text("Email: ${widget.email}"),
//             TextField(
//               controller: passCtrl,
//               obscureText: true,
//               decoration: const InputDecoration(labelText: "New Password"),
//             ),
//             const SizedBox(height: 20),
//             loading
//                 ? const CircularProgressIndicator()
//                 : ElevatedButton(
//                     onPressed: submit,
//                     child: const Text("RESET PASSWORD"),
//                   ),
//           ],
//         ),
//       ),
//     );
//   }
// }
