import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:travel_app_demo/controller/traveller_contr.dart';
import 'package:travel_app_demo/model/travel_post.dart';
import 'package:travel_app_demo/view/favourite.dart';
import 'package:travel_app_demo/view/profile.dart';
import 'package:travel_app_demo/view/seachpage.dart';
import 'package:travel_app_demo/view/upload_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int page = 0;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<TravelPostController>(context, listen: false).fetchPosts();
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 244, 238, 231),
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.transparent,
        color: Colors.white,
        buttonBackgroundColor: const Color(0xFFE8DED1),
        height: 55,
        animationDuration: const Duration(milliseconds: 300),
        items: List.generate(5, (index) {
          IconData icon;
          switch (index) {
            case 0:
              icon = Icons.home_rounded;
              break;
            case 1:
              icon = Icons.search_rounded;
              break;
            case 2:
              icon = Icons.add_a_photo;
              break;
            case 3:
              icon = Icons.favorite_rounded;
              break;
            default:
              icon = Icons.person_rounded;
          }
      
          return Icon(
            icon,
            size: 25,
            color: page == index
                ? const Color(0xFFB87A4B)
                : const Color.fromARGB(255, 135, 134, 134),
          );
        }),
        onTap: (index) {
          setState(() => page = index);
        },
      ),
      body: getCurrentPage(),
    );
  }
  Widget getCurrentPage() {
    switch (page) {
      case 0:
        return HomePage();
      case 1:
        return SearchScreen();
      case 2:
        return UploadScreen();
      case 3:
        return FavoriteScreen();
      case 4:
        return ProfileScreen();
      default:
        return HomePage();
    }
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TravelPostController>(context);

    print('Posts count: ${provider.posts.length}');
    print('Loading: ${provider.isLoading}');
    print('Error: ${provider.errorMessage}');

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 244, 238, 231),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F5F2),
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Travel Feed",
          style: GoogleFonts.tiroKannada(
            fontSize: 22,
            color: Colors.black,
            fontWeight: FontWeight.bold
          )
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search_rounded, color: Color(0xFF3E3E3E)),
            onPressed: () {},
          ),
        ],
      ),
      body: buildHomeContent(provider),
    );
  }
  

  Widget buildHomeContent(TravelPostController provider) {
    if (provider.isLoading) {
      return const Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFB87A4B)),
        ),
      );
    }

    if (provider.errorMessage.isNotEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Error: ${provider.errorMessage}',
              style: const TextStyle(color: Colors.red),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => provider.fetchPosts(),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (provider.posts.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.travel_explore,
              size: 64,
              color: Color(0xFFB87A4B),
            ),
            const SizedBox(height: 16),
            Text(
              'No travel posts yet',
              style: GoogleFonts.tiroKannada(
                fontSize: 18,
                color: const Color(0xFF8B8B8B),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Be the first to share your adventure!',
              style: TextStyle(
                color: Color(0xFF8B8B8B),
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => provider.fetchPosts(),
              child: const Text('Refresh'),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      itemCount: provider.posts.length,
      itemBuilder: (context, index) {
        final post = provider.posts[index];
        print('Post $index: ${post.title} - Likes: ${post.likes}');
        return buildPostCard(post, context);
      },
    );
  }

  Widget buildPostCard(TravelPost post, BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: 2,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(                                                                   // Image
            borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
            child: Image.network(
              post.imageUrl.isNotEmpty 
                  ? post.imageUrl 
                  : 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e',
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 220,
                  width: double.infinity,
                  color: Colors.grey[200],
                  child: const Icon(
                    Icons.photo,
                    size: 50,
                    color: Colors.grey,
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title and location
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        post.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          color: Color(0xFF2C2C2C),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          color: Color(0xFFB87A4B),
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          post.location,
                          style: const TextStyle(
                            color: Color(0xFF8B8B8B),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                
                // Description
                if (post.description.isNotEmpty)
                  Text(
                    post.description,
                    style: const TextStyle(
                      color: Color(0xFF5A5A5A),
                      fontSize: 14,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),           
                const SizedBox(height: 12),
                // Like & View 
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () {
                        Provider.of<TravelPostController>(context, listen: false)
                            .toggleFavorite(post.id!);
                      },
                      icon: Icon(
                        post.likes ? Icons.favorite : Icons.favorite_border,
                        color: post.likes ? Colors.red : Color(0xFFB87A4B),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                       
                      },
                      child: const Text(
                        "View More",
                        style: TextStyle(
                          color: Color(0xFFB87A4B),
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}