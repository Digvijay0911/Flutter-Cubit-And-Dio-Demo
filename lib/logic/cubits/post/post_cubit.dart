import 'package:bloc/bloc.dart';
import 'package:bloc_dio_demo/data/models/post_model.dart';
import 'package:bloc_dio_demo/data/repositories/post_repository.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';

part 'post_state.dart';

class PostCubit extends Cubit<PostState> {
  PostCubit() : super(PostLoadingState()) {
    fetchPosts();
  }

  PostRepository postRepository = PostRepository();

  Future<void> fetchPosts() async {
    try {
      emit(PostLoadingState());
      List<PostModel> posts = await postRepository.fetchPosts();
      emit(PostLoadedState(posts: posts));
    } on DioException catch (ex) {
      emit(PostErrorState(errorMessage: ex.error.toString()));
    }
  }
}
