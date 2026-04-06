part of 'home_bloc.dart';

@immutable
sealed class HomeState {}

final class InitialState extends HomeState {}

final class SuccessState extends HomeState {
  final List<ChatModel> chatsData;

  SuccessState({required this.chatsData});
}
