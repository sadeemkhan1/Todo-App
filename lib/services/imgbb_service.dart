import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

class UploadImages {
  final picker = ImagePicker();

  Future<File?> pickImage() async {
    final XFile? pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
    );
    if (pickedFile != null) {
      return File(pickedFile.path);
    }
    return null;
  }

  Future<String> postImage(File pickedFile) async {
    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse(
          'https://api.imgbb.com/1/upload?key=f48f90dd3b78e4c0c340fe3e6b8b043d',
        ),
      );

      request.files
          .add(await http.MultipartFile.fromPath('image', pickedFile.path));

      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
        String body = await response.stream.bytesToString();
        var jsonData = jsonDecode(body);
        String imageUrl = jsonData["data"]["url"];

        print("Uploaded URL: $imageUrl");

        return imageUrl;
      } else {
        print("Error: ${response.reasonPhrase}");
        return "error";
      }
    } catch (e) {
      print("Exception: $e");
      return "error";
    }
  }
}
