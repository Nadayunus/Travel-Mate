import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'package:travel_app_demo/controller/traveller_contr.dart';
import 'package:travel_app_demo/model/travel_post.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<TravelPostController>(context, listen: false)
            .fetchFavoritePosts());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    backgroundColor: const Color.fromARGB(255, 243, 239, 235),
    appBar: AppBar(
        title: Text(
          "Liked Posts ",
          style: GoogleFonts.tiroKannada(
            fontSize: 22,
            color: Colors.black,
            fontWeight: FontWeight.bold
          )
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFF7F5F2),
      ),
      body: Consumer<TravelPostController>(
        builder: (context, controller, _) {
          if (controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          final favorites = controller.favoritePosts;

          if (favorites.isEmpty) {
            return const Center(
              child: Text(
                "No liked posts yet ",
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
            );
          }

          return ListView.builder(
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              final TravelPost post = favorites[index];
              return Container(
                margin:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      blurRadius: 6,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ListTile(
                  // ignore: unnecessary_null_comparison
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
                          size: 40, color: Colors.grey),
                  title: Text(post.title,style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),),
                  subtitle: Text(post.location,style: TextStyle(color: const Color.fromARGB(255, 138, 137, 137)),),
                  trailing: IconButton(
                    icon: Icon(
                      post.likes ? Icons.favorite : Icons.favorite_border,
                      color: post.likes ? Colors.red : Colors.grey,
                    ),
                    onPressed: () {
                      controller.toggleFavorite(post.id!);
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
