import 'dart:convert';

import 'package:blocapp/block/user_event.dart';
import 'package:blocapp/block/user_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

import '../model/user_model.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  UserBloc() : super(UserInitial()) {
    on<GetAllUserData>((event, emit) async {
      emit(UserLoading());
      try {
        final response = await http.get(Uri.parse('https://fakestoreapi.com/users'));
        if (response.statusCode == 200) {
          final List<dynamic> decodData = jsonDecode(response.body);
          List<UserModel> users = decodData
              .map((e) => UserModel.fromJson(e))
              .toList();
          emit(UserLoaded(users));
        } else {
          emit(UserError('Failed to load users!'));
        }
      } catch (e) {
        emit(UserError(e.toString()));
      }
    });
  }
}
