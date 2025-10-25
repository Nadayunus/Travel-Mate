// // verify_otp_page.dart
// import 'package:flutter/material.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class VerifyOtpPage extends StatefulWidget {
//   final String phone;
//   const VerifyOtpPage({required this.phone, super.key});
//   @override
//   State<VerifyOtpPage> createState() => _VerifyOtpPageState();
// }

// class _VerifyOtpPageState extends State<VerifyOtpPage> {
//   final TextEditingController _otpController = TextEditingController();
//   bool _loading = false;

//   Future<void> _verify() async {
//     final otp = _otpController.text.trim();
//     if (otp.length < 4) {
//       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Enter the OTP')));
//       return;
//     }
//     setState(() => _loading = true);
//     try {
//       final res = await Supabase.instance.client.auth.verifyOTP(
//         type: OtpType.sms, // or OtpType.signup depending on your flow
//         token: otp,
//         phone: widget.phone,
//       );
//       final session = res.session;
//       if (session != null) {
//         // Successfully signed in — session.user available
//         Navigator.of(context).pushReplacementNamed('/home'); // change to your home route
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Verification failed')));
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error verifying OTP: $e')));
//     } finally {
//       setState(() => _loading = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Verify OTP')),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             Text('Enter the 6-digit code sent to ${widget.phone}'),
//             TextField(
//               controller: _otpController,
//               keyboardType: TextInputType.number,
//               decoration: const InputDecoration(labelText: 'OTP'),
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: _loading ? null : _verify,
//               child: _loading ? const CircularProgressIndicator() : const Text('Verify'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
