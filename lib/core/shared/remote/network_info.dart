import '../shared.dart';

abstract class NetworkInfo {
  Future<bool> get online;
}

class NetworkInfoImpl implements NetworkInfo {
  final Client client;

  NetworkInfoImpl({
    required this.client,
  });

  @override
  Future<bool> get online async {
    try {
      final response = await client.head(Uri.parse('https://google.com')).timeout(const Duration(seconds: 3));
      return response.statusCode >= 200 && response.statusCode < 300;
    } catch (_) {
      return false;
    }
  }
}
