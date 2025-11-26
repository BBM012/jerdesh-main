// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:jerdesh_moscow/model/user_register_model.dart';

class AuthState {
  RegisterUserModel? registerUserModel;
  bool success;
  bool loading;
  bool successLogin;
  AuthState({
    RegisterUserModel? registerUserModel,
    this.success = false,
    this.loading = false,
    this.successLogin = false,
  });

  AuthState copyWith({
    RegisterUserModel? registerUserModel,
    bool? success,
    bool? loading,
    String? phoneNumber,
    bool? successLogin,
  }) {
    return AuthState(
      registerUserModel: registerUserModel ?? this.registerUserModel,
      success: success ?? this.success,
      loading: loading ?? this.loading,
      successLogin: successLogin ?? this.successLogin,
    );
  }
 }


