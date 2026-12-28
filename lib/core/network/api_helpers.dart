import '../error/exceptions.dart';
import '../error/failure.dart';
import '../utils/result.dart';
import 'api_client.dart';
import 'api_response.dart';

Future<Result<T>> apiResult<T>(Future<T> Function() request) async {
  try {
    return Success(await request());
  } on AppException catch (e) {
    return Error(e.toFailure());
  } on Object {
    return const Error(UnknownFailure(message: 'Invalid API response'));
  }
}

Future<List<Map<String, dynamic>>> apiPages(
  ApiClient api,
  String path, {
  Map<String, dynamic>? query,
  void Function(Map<String, dynamic> page)? onPage,
}) async {
  final items = <Map<String, dynamic>>[];
  final seen = <String>{};
  String? cursor;
  do {
    final page = asMap(
      await api.get(path, queryParameters: {...?query, 'cursor': cursor}),
    );
    onPage?.call(page);
    items.addAll(page.listOf('items'));
    cursor = page.strOrNull('nextCursor');
    if (cursor != null && !seen.add(cursor)) {
      throw const ParsingException('Repeated pagination cursor');
    }
  } while (cursor != null);
  return items;
}
