import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:travel_app_demo/view/home.dart';
import 'package:travel_app_demo/widgets/custom_inputfield.dart';
import 'package:travel_app_demo/widgets/image_upload.dart';
import '../controller/traveller_contr.dart';
import '../widgets/gradient_button.dart';

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  final TextEditingController placeController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  File? selectedImage;
  bool isSubmit = false;

  Future<void> savePlace() async {
    if (placeController.text.isEmpty ||
        locationController.text.isEmpty ||
        descriptionController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please fill all fields'),
          backgroundColor: Colors.red[400],
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
      return;
    }

    setState(() {
      isSubmit = true;
    });

    try {
      final provider = Provider.of<TravelPostController>(context, listen: false);
    
      await provider.addPost(
        title: placeController.text,
        location: locationController.text,
        description: descriptionController.text,
        imageFile: selectedImage,
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Place saved successfully!'),
          backgroundColor: Colors.green[400],
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> HomeScreen()));
      
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to save place: $e'),
          backgroundColor: Colors.red[400],
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
    } finally {
      setState(() {
        isSubmit = false;
      });
    }
  }
  void _clearForm() {
    placeController.clear();
    locationController.clear();
    descriptionController.clear();
    setState(() {
      selectedImage = null;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:const Color.fromARGB(255, 247, 242, 237),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F5F2),
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Add New Place",
          style: GoogleFonts.tiroKannada(
            fontSize: 22,
            color: Colors.black,
            fontWeight: FontWeight.bold
          )
        ),
      ),
      body: isSubmit
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF6C63FF)),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Saving your place...',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            )
          : SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  ImageUploadCard(
                    imageFile: selectedImage,
                    onImageChanged: (File? image) {
                      setState(() {
                        selectedImage = image;
                      });
                    },
                  ),

                  const SizedBox(height: 25),
                  Container(
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blue.withOpacity(0.1),
                          blurRadius: 20,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        CustomInputField(
                          controller: placeController,
                          label: 'Place Name',
                          hintText: 'enter place',
                          icon: Icons.place_outlined,
                        ),
                        const SizedBox(height: 20),
                        CustomInputField(
                          controller: locationController,
                          label: 'Location',
                          hintText: 'current location',
                          icon: Icons.location_on_outlined,
                        ),
                        const SizedBox(height: 20),
                        CustomInputField(
                          controller: descriptionController,
                          label: 'Description',
                          hintText: 'describe your experience...',
                          icon: Icons.description_outlined,
                          maxLines: 4,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  GradientButton(
                    text: 'Save',
                    onPressed: savePlace,
                  ),
                ],
              ),
            ),
    );
  }
}