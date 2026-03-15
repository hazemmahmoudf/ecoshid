import 'package:file_picker/file_picker.dart';

class FilePickerService {

  Future<PlatformFile?> pickSvg() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['svg'],
    );

    if (result != null && result.files.isNotEmpty) {
      return result.files.first;
    }

    return null;
  }
}