import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:telegram_app/core/models/chat/chat_model.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(InitialState()) {
    loadHomeChats();
  }

  void loadHomeChats() {
    return on<LoadData>((event, emit) async {
      // to show loading progress indicator
      await Future.delayed(Duration(seconds: 5));

      // use the local chats dummy data and save it into a list of ChatModel
      final String response = await rootBundle.loadString(
        "lib/data/dummy_chats.json",
      );

      final data = await json.decode(response);

      final List<ChatModel> chatsData = List.from(
        data,
      ).map((element) => ChatModel.fromJson(element)).toList();

      emit(SuccessState(chatsData: chatsData));
    });
  }
}
