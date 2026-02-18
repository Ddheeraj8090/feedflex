import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/image_provider.dart';
import '../widgets/fixed_card.dart';
import '../widgets/dynamic_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isFixedLayout = true;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ImageProviderModel>(context);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          "FeedFlex",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
            decoration: BoxDecoration(
              color: isFixedLayout ? Colors.blue : Colors.grey[300],
              borderRadius: BorderRadius.circular(8),
            ),
            child: IconButton(
              icon: Icon(
                Icons.view_agenda,
                color: isFixedLayout ? Colors.white : Colors.black54,
              ),
              onPressed: () {
                setState(() {
                  isFixedLayout = true;
                });
              },
              tooltip: 'Fixed Layout',
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
            decoration: BoxDecoration(
              color: !isFixedLayout ? Colors.blue : Colors.grey[300],
              borderRadius: BorderRadius.circular(8),
            ),
            child: IconButton(
              icon: Icon(
                Icons.dynamic_feed,
                color: !isFixedLayout ? Colors.white : Colors.black54,
              ),
              onPressed: () {
                setState(() {
                  isFixedLayout = false;
                });
              },
              tooltip: 'Dynamic Layout',
            ),
          ),
        ],
      ),
      floatingActionButton: provider.isUploading
          ? null
          : FloatingActionButton.extended(
              onPressed: provider.pickImages,
              icon: const Icon(Icons.add_photo_alternate,color: Colors.white),
              label: const Text('Add Images' , style: TextStyle(color: Colors.white),),
              backgroundColor: Colors.blue,
            ),
      body: Stack(
        children: [
          provider.images.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.photo_library_outlined,
                        size: 80,
                        color: Colors.grey[400],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No images yet',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Tap the button below to add images',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.only(bottom: 80),
                  itemCount: provider.images.length,
                  itemBuilder: (context, index) {
                    final image = provider.images[index];
                    return isFixedLayout
                        ? FixedCard(
                            imageModel: image,
                            onDelete: () => provider.removeImage(index),
                          )
                        : DynamicCard(
                            imageModel: image,
                            onDelete: () => provider.removeImage(index),
                          );
                  },
                ),
          if (provider.isUploading)
            Container(
              color: Colors.black54,
              child: Center(
                child: Card(
                  margin: const EdgeInsets.all(32),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const CircularProgressIndicator(),
                        const SizedBox(height: 16),
                        Text(
                          'Uploading Images...',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[800],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${provider.uploadProgress} / ${provider.totalImages}',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
