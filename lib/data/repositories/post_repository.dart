import 'package:bloc_dio_demo/data/models/post_model.dart';
import 'package:bloc_dio_demo/data/repositories/api/api.dart';
import 'package:dio/dio.dart';

class PostRepository {
  // -------------------------------------------------------------
  Api api = Api();

  // -------------------------------------------------------------

  Future<List<PostModel>> fetchPosts() async {
    try {
      Response response = await api.sendRequest.get("/posts");
      List<dynamic> postMaps = response.data;
      return postMaps.map((data) => PostModel.fromJson(data)).toList();
    } catch (ex) {
      rethrow;
    }
  }
}
