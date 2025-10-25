import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:travel_app_demo/controller/search.dart';
import 'package:travel_app_demo/model/travel_post.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}
class _SearchScreenState extends State<SearchScreen> {
  
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<SearchsController>(context, listen: false).fetchAllPosts());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 243, 239, 235),
      appBar: AppBar(
        title: Text(
          "Search ",
          style: GoogleFonts.tiroKannada(
            fontSize: 22,
            color: Colors.black,
            fontWeight: FontWeight.bold
          )
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFF7F5F2),
      ),
      body: Consumer<SearchsController>(
        builder: (context, controller, _) {
          return Column(
            children: [
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: TextField(
                  onChanged: controller.searchPosts,
                  decoration: InputDecoration(
                    hintText: "Search by name, location...",
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),
              if (controller.isLoading)
                const Center(child: CircularProgressIndicator()),
              if (!controller.isLoading)
                Expanded(
                  child: controller.filteredPosts.isEmpty
                      ? const Center(
                          child: Text(
                            "No results found",
                            style: TextStyle(color: Colors.grey),
                          ),
                        )
                      : ListView.builder(
                          itemCount: controller.filteredPosts.length,
                          itemBuilder: (context, index) {
                            final TravelPost post =
                                controller.filteredPosts[index];
                            return Container(
                              margin: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 255, 255, 255),
                                borderRadius: BorderRadius.circular(18),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.2),
                                    blurRadius: 6,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: ListTile(
                                leading: post.imageUrl != null
                                    ? ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: Image.network(
                                          post.imageUrl!,
                                          width: 60,
                                          height: 60,
                                          fit: BoxFit.cover,
                                        ),
                                      )
                                    : const Icon(Icons.image_not_supported,
                                        size: 40, color: Color.fromARGB(255, 85, 85, 85)),
                                title: Text(post.title,style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),),
                                subtitle: Text(post.location,style: TextStyle(color: const Color.fromARGB(255, 129, 128, 128))),
                              ),
                            );
                          },
                        ),
                ),
            ],
          );
        },
      ),
    );
  }
}
