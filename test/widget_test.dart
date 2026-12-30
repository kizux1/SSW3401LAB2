import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dice_app/dice_roller.dart';
import 'package:dice_app/gradient_container.dart';
import 'package:dice_app/main.dart';

/// Asset bundle that loads dice PNG assets directly from the local filesystem,
/// allowing widget tests to pass both with and without `--no-test-assets`.
class _LocalAssetBundle extends CachingAssetBundle {
  static const List<String> _diceAssets = [
    'assets/dice-1.png',
    'assets/dice-2.png',
    'assets/dice-3.png',
    'assets/dice-4.png',
    'assets/dice-5.png',
    'assets/dice-6.png',
  ];

  @override
  Future<ByteData> load(String key) async {
    if (key == 'AssetManifest.bin') {
      final manifest = <String, List<Map<String, Object>>>{
        for (final asset in _diceAssets)
          asset: [
            {'asset': asset},
          ],
      };
      return const StandardMessageCodec().encodeMessage(manifest)!;
    }

    if (key == 'AssetManifest.json') {
      final manifest = <String, List<String>>{
        for (final asset in _diceAssets) asset: [asset],
      };
      final bytes = utf8.encode(jsonEncode(manifest));
      return ByteData.sublistView(Uint8List.fromList(bytes));
    }

    final file = File(key);
    if (await file.exists()) {
      final bytes = await file.readAsBytes();
      return ByteData.sublistView(Uint8List.fromList(bytes));
    }

    throw FlutterError('Unable to load asset: "$key".');
  }
}

void main() {
  testWidgets('Renders dice roller and updates dice image on press', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      DefaultAssetBundle(
        bundle: _LocalAssetBundle(),
        child: const DiceRollApp(),
      ),
    );
    await tester.pump();

    expect(find.byType(GradientContainer), findsOneWidget);
    expect(find.byType(DiceRoller), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
    expect(find.text('Press Me'), findsOneWidget);

    final initialImage = tester.widget<Image>(find.byType(Image));
    final initialProvider = initialImage.image as AssetImage;
    expect(initialProvider.assetName, 'assets/dice-5.png');

    final diceAssetPattern = RegExp(r'^assets/dice-[1-6]\.png$');
    for (var i = 0; i < 10; i++) {
      await tester.tap(find.text('Press Me'));
      await tester.pump();

      final currentImage = tester.widget<Image>(find.byType(Image));
      final currentProvider = currentImage.image as AssetImage;
      expect(currentProvider.assetName, matches(diceAssetPattern));
    }
  });
}
