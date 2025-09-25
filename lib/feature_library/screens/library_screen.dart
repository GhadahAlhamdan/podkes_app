import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        _isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: const Color(0xFF1F1D2B),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1F1D2B),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("Library", style: textTheme.titleMedium),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          children: [
            // First container
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                width: screenWidth,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _isLoading
                        ? buildShimmerContainer()
                        : buildContainer("Played recently", [
                            buildCustomTile(
                              "assets/Group 2.png",
                              "Podcast Medoan",
                              "Today",
                              textTheme,
                            ),
                            buildCustomTile(
                              "assets/image 3.png",
                              "Podcast Antono",
                              "Yesterday",
                              textTheme,
                            ),
                            buildCustomTile(
                              "assets/Group 2.png",
                              "Podcast Medoan",
                              "Yesterday",
                              textTheme,
                            ),
                          ]),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Second container
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                width: screenWidth,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _isLoading
                        ? buildShimmerContainer()
                        : buildContainer("Your Playlists", [
                            buildCustomTile(
                              "assets/Plus.png",
                              "Create Playlist",
                              null,
                              textTheme,
                            ),
                            buildCustomTile(
                              "assets/Album Art.png",
                              "Kumpulan kocakers",
                              "4 Channel * 20 Playlist",
                              textTheme,
                            ),
                            buildCustomTile(
                              "assets/Album Art-2.png",
                              "Membagongkan",
                              "Yesterday",
                              textTheme,
                            ),
                          ]),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildContainer(String titleText, List<Widget> children) {
    return Container(
      width: 350,
      height: 350,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF252836),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(titleText, style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 10),
          ...children,
        ],
      ),
    );
  }

  Widget buildCustomTile(
    String image,
    String title,
    String? subtitle,
    TextTheme textTheme,
  ) {
    return ListTile(
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: Image.asset(image, width: 50, height: 50, fit: BoxFit.cover),
      ),
      title: Text(
        title,
        style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle,
              style: textTheme.bodyMedium?.copyWith(color: Colors.grey),
            )
          : null,
      contentPadding: const EdgeInsets.symmetric(vertical: 4.0),
    );
  }

  Widget buildShimmerContainer() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[800]!,
      highlightColor: Colors.grey[700]!,
      child: Container(
        width: 350,
        height: 350,
        decoration: BoxDecoration(
          color: Colors.grey[800],
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }
}
