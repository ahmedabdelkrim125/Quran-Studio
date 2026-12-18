import 'package:share_plus/share_plus.dart';

class ShareHelper {
  ShareHelper._();

  static Future<void> shareAudio(String path) {
    return SharePlus.instance.share(ShareParams(files: [XFile(path)]));
  }
}
