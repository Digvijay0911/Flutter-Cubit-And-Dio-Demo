part of 'post_cubit.dart';

@immutable
sealed class PostState {}

class PostLoadingState extends PostState {}

class PostLoadedState extends PostState {
  final List<PostModel> posts;
  PostLoadedState({required this.posts});
}

class PostErrorState extends PostState {
  final String errorMessage;
  PostErrorState({required this.errorMessage});
}
