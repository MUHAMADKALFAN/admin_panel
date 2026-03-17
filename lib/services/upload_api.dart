import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class UploadApi {
  static const base = "http://192.168.1.5:5000/api/upload";
    // static const base = "http://192.168.1.5:5000/api/upload";

  static Future<String> uploadImage(File file) async {
    final request = http.MultipartRequest("POST", Uri.parse(base));

    request.files.add(await http.MultipartFile.fromPath("image", file.path));

    final res = await request.send();

    final body = await res.stream.bytesToString();

    final data = jsonDecode(body);

    return data["imageUrl"];
  }
}
