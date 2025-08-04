import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image/image.dart' as img;

class SkinTypeDetector extends StatefulWidget {
  @override
  _SkinTypeDetectorState createState() => _SkinTypeDetectorState();
}

class _SkinTypeDetectorState extends State<SkinTypeDetector> {
  File? _imageFile;
  String _skinType = "No image selected";
  String _suggestion = "";

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      File imageFile = File(pickedFile.path);
      setState(() {
        _imageFile = imageFile;
        _skinType = "Analyzing...";
        _suggestion = "";
      });

      String skinType = await _detectSkinType(imageFile);
      setState(() {
        _skinType = skinType;
        _suggestion = _getSuggestion(skinType);
      });
    } else {
      setState(() {
        _skinType = "No image selected";
        _suggestion = "";
      });
    }
  }

  Future<String> _detectSkinType(File imageFile) async {
    final bytes = await imageFile.readAsBytes();
    final decodedImage = img.decodeImage(bytes);

    if (decodedImage == null) return "Failed to decode image";

    double totalR = 0, totalG = 0, totalB = 0;
    int sampleCount = 0;

    for (int y = 0; y < decodedImage.height; y += 10) {
      for (int x = 0; x < decodedImage.width; x += 10) {
        final pixel = decodedImage.getPixel(x, y);
        final r = pixel.r.toDouble();
        final g = pixel.g.toDouble();
        final b = pixel.b.toDouble();

        totalR += r;
        totalG += g;
        totalB += b;
        sampleCount++;
      }
    }

    final avgR = totalR / sampleCount;
    final avgG = totalG / sampleCount;
    final avgB = totalB / sampleCount;

    final brightness = (avgR + avgG + avgB) / 3;

    if (brightness > 170) {
      return "Dry Skin";
    } else if (avgG > avgR && avgG > avgB) {
      return "Acne-prone Skin";
    } else {
      return "Oily Skin";
    }
  }

  String _getSuggestion(String skinType) {
    switch (skinType) {
      case "Dry Skin":
        return "Use a hydrating cleanser and rich moisturizer.";
      case "Oily Skin":
        return "Use oil-free products and cleanse twice daily.";
      case "Acne-prone Skin":
        return "Use salicylic acid cleanser and non-comedogenic products.";
      default:
        return "";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Skin Type Detector')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _imageFile == null
                ? Container(
              width: 250,
              height: 250,
              color: Colors.grey[300],
              child: Icon(Icons.image, size: 100, color: Colors.grey[700]),
            )
                : Image.file(_imageFile!, width: 250, height: 250, fit: BoxFit.cover),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _pickImage,
              child: Text("Pick Image from Gallery"),
            ),
            SizedBox(height: 20),
            Text("Detected Skin Type:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            SizedBox(height: 10),
            Text(_skinType, style: TextStyle(fontSize: 16, color: Colors.blueAccent)),
            SizedBox(height: 20),
            if (_suggestion.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Skincare Suggestion:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  SizedBox(height: 8),
                  Text(_suggestion, style: TextStyle(fontSize: 14)),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
