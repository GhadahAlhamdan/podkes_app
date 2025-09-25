import 'package:flutter/material.dart';
import 'package:podkes_app/appColor/app_color.dart';
import 'package:podkes_app/feature_discover/screens/now_playing_screen.dart';
import 'package:podkes_app/feature_discover/controller/category_tabs_widget.dart';
import 'package:shimmer/shimmer.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  int selectedIndex = 0;
  final CategoryTabs categoryTabs = CategoryTabs();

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
    final categories = categoryTabs.categories;
    final categoryData = categoryTabs.categoryData;

    return Scaffold(
      drawer: Drawer(
        backgroundColor: AppColors.containerBackground,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                color: AppColors.scaffoldBackground,
              ),
              child: Text(
                'Menu',
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(fontSize: 24),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home, color: AppColors.whiteText),
              title: Text('Home', style: Theme.of(context).textTheme.bodyLarge),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.settings, color: AppColors.whiteText),
              title: Text(
                'Settings',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: AppColors.scaffoldBackground,
        title: Text(
          "Podkes",
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu_sharp),
            color: AppColors.whiteText,
            iconSize: 35,
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notification_add_rounded),
            color: AppColors.whiteText,
            iconSize: 30,
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  backgroundColor: AppColors.containerBackground,
                  title: Text(
                    "Notifications",
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  content: Text(
                    "You have new notifications.",
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("OK"),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SizedBox(
              height: 65,
              width: double.infinity,
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search",
                  hintStyle: TextStyle(color: AppColors.greyText),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: AppColors.containerBackground,
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.search),
                    color: AppColors.greyText,
                    onPressed: () {},
                  ),
                ),
              ),
            ),
          ),

          // Category Tabs
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: List.generate(categories.length, (index) {
                final isSelected = selectedIndex == index;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                      _isLoading = true;
                      Future.delayed(const Duration(seconds: 1), () {
                        setState(() => _isLoading = false);
                      });
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 8),
                    width: index == 0 ? 59 : (index == 1 ? 85 : 103),
                    height: 36,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: AppColors.containerBackground,
                    ),
                    child: Center(
                      child: Text(
                        categories[index],
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: isSelected
                              ? AppColors.whiteText
                              : AppColors.greyText,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),

          if (selectedIndex == 0)
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 12.0,
                vertical: 8.0,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Trending",
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),

          // Grid with shimmer
          Expanded(
            child: _isLoading
                ? GridView.builder(
                    padding: const EdgeInsets.all(12),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 6,
                          crossAxisSpacing: 12,
                          childAspectRatio: 160 / 225,
                        ),
                    itemCount: 6,
                    itemBuilder: (_, __) => Shimmer.fromColors(
                      baseColor: Colors.grey[800]!,
                      highlightColor: Colors.grey[700]!,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.grey[800],
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(12),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 6,
                          crossAxisSpacing: 12,
                          childAspectRatio: 160 / 225,
                        ),
                    itemCount: categoryData[categories[selectedIndex]]!.length,
                    itemBuilder: (context, index) {
                      final item =
                          categoryData[categories[selectedIndex]]![index];
                      return GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => NowPlayingScreen(
                              image: item["image"]!,
                              title: item["title"]!,
                              subtitle: item["subtitle"]!,
                            ),
                          ),
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.containerBackground,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(6),
                                  topRight: Radius.circular(6),
                                ),
                                child: Image.asset(
                                  item["image"]!,
                                  width: double.infinity,
                                  height: 140,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item["title"]!,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(
                                            fontWeight: FontWeight.w700,
                                            fontSize: 13,
                                          ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      item["subtitle"]!,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                            color: AppColors.greyText,
                                            fontSize: 12,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
