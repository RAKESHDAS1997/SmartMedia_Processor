import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:smart_media_processor/smart_media_processor.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String? videoPath;
  String? thumbnailPath;

  final ImagePicker _picker = ImagePicker();

  /// 📌 Pick video from gallery
  Future<void> pickVideo() async {
    final XFile? video = await _picker.pickVideo(
      source: ImageSource.gallery,
    );

    if (video != null) {
      setState(() {
        videoPath = video.path;
        thumbnailPath = null;
      });
    }
  }

  /// 📌 Generate thumbnail using plugin
  Future<void> generateThumb() async {
    if (videoPath == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select video first")),
      );
      return;
    }

    final result =
        await SmartMediaProcessor.generateThumbnail(videoPath!);

    setState(() {
      thumbnailPath = result;
    });
  }



  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Video Thumbnail App")),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              ElevatedButton(
                onPressed: pickVideo,
                child: const Text("Pick Video"),
              ),

              const SizedBox(height: 10),

              if (videoPath != null)
                Text("Selected: ${videoPath!.split('/').last}"),

              const SizedBox(height: 20),

            

              ElevatedButton(
                onPressed: generateThumb,
                child: const Text("Generate Thumbnail"),
              ),

              const SizedBox(height: 20),

              if (thumbnailPath != null)
                Image.file(
                  File(thumbnailPath!),
                  height: 200,
                ),
            ],
          ),
        ),
      ),
    );
  }
}