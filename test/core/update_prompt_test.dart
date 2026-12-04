import 'package:flutter_test/flutter_test.dart';
import 'package:waysim/core/services/store_version_service.dart';
import 'package:waysim/core/utils/store_links.dart';

void main() {
  const body =
      '{"resultCount":1,"results":[{"version":"1.2.0","trackViewUrl":"https://apps.apple.com/app/id1"}]}';

  group('iTunes lookup', () {
    test('newer store version is offered with its link', () {
      final r = StoreVersionServiceImpl.parseItunes(body, '1.1.9');
      expect(r?.version, '1.2.0');
      expect(r?.url, 'https://apps.apple.com/app/id1');
    });

    test('same or newer installed version shows nothing', () {
      expect(StoreVersionServiceImpl.parseItunes(body, '1.2.0'), isNull);
      expect(StoreVersionServiceImpl.parseItunes(body, '1.10.0'), isNull);
    });

    test('garbage or empty answers show nothing', () {
      expect(StoreVersionServiceImpl.parseItunes('nope', '1.0.0'), isNull);
      expect(
        StoreVersionServiceImpl.parseItunes('{"results":[]}', '1.0.0'),
        isNull,
      );
      expect(StoreVersionServiceImpl.parseItunes(null, '1.0.0'), isNull);
    });
  });

  test('Play page version is read from the listing', () {
    expect(StoreVersionServiceImpl.parsePlayPage('x [[["1.0.5"]] y'), '1.0.5');
    expect(StoreVersionServiceImpl.parsePlayPage('nothing'), isNull);
    expect(StoreVersionServiceImpl.parsePlayPage(null), isNull);
  });

  group('store link', () {
    test('uses the store\'s own link when it has one', () {
      expect(
        storeUri(
          preferred: 'https://apps.apple.com/app/id1',
          isIOS: true,
        ).toString(),
        'https://apps.apple.com/app/id1',
      );
    });

    test('otherwise the platform store page', () {
      expect(storeUri(isIOS: true).host, 'apps.apple.com');
      expect(storeUri(isIOS: false, isAndroid: true).host, 'play.google.com');
    });

    test('unknown platform falls back to the website', () {
      expect(storeUri(isIOS: false, isAndroid: false).host, 'waysim.co');
      expect(
        storeUri(
          isIOS: false,
          isAndroid: false,
          fallback: 'https://waysim.co/x',
        ).path,
        '/x',
      );
    });
  });
}
