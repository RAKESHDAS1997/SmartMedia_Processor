# Smart Media Processor

A powerful Flutter plugin to generate video thumbnails using native Android (Kotlin) and iOS (Swift) APIs.

This plugin provides fast and efficient thumbnail generation without using FFmpeg.

---

## 🚀 Features

- 🎥 Generate thumbnail from video files
- ⚡ Native performance (Kotlin + Swift)
- 📱 Supports Android & iOS
- 🚫 No FFmpeg dependency
- 🧩 Easy to integrate

---

## 📦 Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  smart_media_processor: ^0.0.1


  🧑‍💻 Usage
import 'package:smart_media_processor/smart_media_processor.dart';

final thumbnailPath =
    await SmartMediaProcessor.generateThumbnail(videoPath);

📱 Example
Pick video from gallery
Generate thumbnail
Display thumbnail in UI


⚙️ Platform Support
Platform	Supported
Android	✅
iOS	✅

👨‍💻 Author

Rakesh Kumar Das