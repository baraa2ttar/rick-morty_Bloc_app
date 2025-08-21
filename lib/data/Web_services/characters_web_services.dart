import 'package:breakingbad_block_app/constants/Strings.dart';
import 'package:dio/dio.dart';

class CharactersWebServices {
  late Dio dio;
  CharactersWebServices() {
    BaseOptions options = BaseOptions(
      baseUrl: baseUrl,
      receiveDataWhenStatusError: true,
      connectTimeout: Duration(seconds: 20),
      receiveTimeout: Duration(seconds: 20),
    );
    dio = Dio(options);
  }
  Future<List<dynamic>> getAllCharacters() async {
    Response response = await dio.get(baseUrl);
    print(response.data.toString());

    if (response.statusCode == 200) {
      // Parse the JSON response
      final Map<String, dynamic> data = response.data;
      // Access the results
      return data['results'];
    } else {
      throw Exception('Failed to load characters');
    }
  }
}
