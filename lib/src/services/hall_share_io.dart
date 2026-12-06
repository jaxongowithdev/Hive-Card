import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

Future<void> shareHallJson(String json) async {
  final dir = await getTemporaryDirectory();
  final file = File('${dir.path}/hive-card.json');
  await file.writeAsString(json);
  await Share.shareXFiles(
    [
      XFile(
        file.path,
        mimeType: 'application/json',
        name: 'hive-card.json',
      ),
    ],
    subject: 'Hive Card',
  );
}
