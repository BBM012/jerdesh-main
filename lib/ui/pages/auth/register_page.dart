// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:jerdesh_moscow/bloc/auth_bloc.dart';
import 'package:jerdesh_moscow/bloc/auth_event.dart';
import 'package:jerdesh_moscow/main.dart';
import 'package:jerdesh_moscow/model/user_register_model.dart';
import 'package:jerdesh_moscow/ui/pages/auth/auth_page.dart';
import 'package:jerdesh_moscow/ui/pages/auth/login_page.dart';
import 'package:jerdesh_moscow/ui/pages/auth/verify_page.dart';
import 'package:jerdesh_moscow/ui/pages/widget/button.dart';
import 'package:jerdesh_moscow/ui/pages/widget/text_field.dart';
import 'package:jerdesh_moscow/utils/route.dart';

class RegisterPage extends StatelessWidget {
  TextEditingController phoneController = TextEditingController();
  TextEditingController fullnameController = TextEditingController();
    RegisterPage({
    Key? key,
    
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // context.read<AuthBloc>();
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(
              height: 80,
            ),
            const Text(
              'Добро пожаловать',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(
              height: 8,
            ),
            Text(
              'Зарегистрируйтесь, чтобы использовать все функции сайта :',
              style: TextStyle(
                  fontSize: 16, color: Color.fromRGBO(161, 175, 191, 1)),
            ),
            SizedBox(
              height: 24,
            ),
         MTextfield(controller: fullnameController, hint: 'Имя',),
            SizedBox(
              height: 16,
            ),
            SizedBox(
              height: 8,
            ),
            TextField(
              controller: phoneController,
              // obscureText: true,
              decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(32)),
                  hintText: 'Номер телефона'),
            ),
            SizedBox(
              height: 8,
            ),
            Text(
              'Я принимаю условия пользовательского соглашения и политики конфиденциальности',
              style: TextStyle(
                  fontSize: 16, color: Color.fromRGBO(161, 175, 191, 1)),
            ),
            SizedBox(
              height: 24,
            ),
            SizedBox(
              width: double.infinity,
              child: Mbutton(
                text: 'Зарегистрироваться',
                onTap: () {
                  context.read<AuthBloc>().add(
                        AuthRequestOtp(phoneNumber: phoneController.text),
                      );
                  Mroute.push(
                      context,
                      PhoneRegisterPage(
                        registerUserModel: RegisterUserModel(
                            phoneNumber: phoneController.text,
                            fullName: fullnameController.text),
                      ));
                },
              ),

              // child: Container(
              //   width: double.infinity,
              //   height: 48,
              //   child: InkWell(
              //     onTap: () {
              //       context
              //           .read<AuthBloc>()
              //           .add(AuthRequestOtp(phoneNumber: phoneController.text));
              //       Mroute.push(context, PhoneRegisterPage());
              //     },
              //     child: Text(
              //       'Зарегистрироваться',
              //       style: TextStyle(fontSize: 15, color: Colors.black),
              //     ),
              //   ),
              // ),
            ),
            Spacer(),
            Center(
              child: InkWell(
                  onTap: () {
                    Mroute.push(context, LoginPage());
                  },
                  child: Text('Уже есть аккаунт? Войдите')),
            ),
            SizedBox(
              height: 20,
            ),
          ],
        ),
      ),
    );
  }
}
