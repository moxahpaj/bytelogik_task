import 'package:bytelogik/features/onboarding/login_register_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../di.dart';

class LoginOrRegisterScreen extends ConsumerStatefulWidget {
  const LoginOrRegisterScreen({Key? key}) : super(key: key);

  @override
  LoginOrRegisterScreenState createState() => LoginOrRegisterScreenState();
}

class LoginOrRegisterScreenState extends ConsumerState<LoginOrRegisterScreen> {
  late LoginRegisterProvider _loginRegisterProvider;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    _loginRegisterProvider = ref.watch(loginRegisterProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Stack(
          children: [
            Container(
              padding: EdgeInsets.all(14.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  /// login or register
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            _loginRegisterProvider.setIsRegister(false);
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16.h,
                              vertical: 12.h,
                            ),
                            decoration: BoxDecoration(
                              color:
                                  !_loginRegisterProvider.isRegister
                                      ? Colors.green
                                      : null,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(10.h),
                                bottomLeft: Radius.circular(10.h),
                              ),
                              border: Border.all(width: 1, color: Colors.green),
                            ),
                            child: Text(
                              'Login',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color:
                                    !_loginRegisterProvider.isRegister
                                        ? Colors.white
                                        : Colors.green,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            _loginRegisterProvider.setIsRegister(true);
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16.h,
                              vertical: 12.h,
                            ),
                            decoration: BoxDecoration(
                              color:
                                  _loginRegisterProvider.isRegister
                                      ? Colors.green
                                      : null,
                              borderRadius: BorderRadius.only(
                                topRight: Radius.circular(10.h),
                                bottomRight: Radius.circular(10.h),
                              ),
                              border: Border.all(width: 1, color: Colors.green),
                            ),
                            child: Text(
                              'Register',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color:
                                    _loginRegisterProvider.isRegister
                                        ? Colors.white
                                        : Colors.green,

                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),

                  /// form
                  Expanded(
                    child: Form(
                      key: _loginRegisterProvider.formKey,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          /// name
                          if (_loginRegisterProvider.isRegister) ...[
                            TextFormField(
                              controller: _loginRegisterProvider.nameController,
                              decoration: InputDecoration(
                                counterText: '',
                                isDense: true,
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 12.h,
                                  vertical: 16.h,
                                ),
                                hintText: 'Enter name',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.h),
                                  borderSide: BorderSide(
                                    color: Colors.black,
                                    width: 1.h,
                                  ),
                                ),
                              ),
                              keyboardType: TextInputType.name,
                              validator: (value) {
                                return _loginRegisterProvider.validateName(
                                  _loginRegisterProvider.nameController.text
                                      .trim(),
                                );
                              },
                            ),
                            SizedBox(height: 10.h),
                          ],

                          /// email
                          TextFormField(
                            controller: _loginRegisterProvider.emailController,
                            decoration: InputDecoration(
                              counterText: '',
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 12.h,
                                vertical: 16.h,
                              ),
                              hintText: 'Enter email',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10.h),
                                borderSide: BorderSide(
                                  color: Colors.black,
                                  width: 1.h,
                                ),
                              ),
                            ),
                            validator: (value) {
                              return _loginRegisterProvider.validateEmail(
                                _loginRegisterProvider.emailController.text
                                    .trim(),
                              );
                            },
                          ),
                          SizedBox(height: 10.h),

                          /// password
                          TextFormField(
                            controller:
                                _loginRegisterProvider.passwordController,
                            decoration: InputDecoration(
                              counterText: '',
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 12.h,
                                vertical: 16.h,
                              ),
                              hintText: 'Enter password',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10.h),
                                borderSide: BorderSide(
                                  color: Colors.black,
                                  width: 1.h,
                                ),
                              ),
                              suffixIcon: GestureDetector(
                                onTap: () {
                                  _loginRegisterProvider.showOrHidePassword();
                                },
                                child: Image.asset(
                                  _loginRegisterProvider.showPassword
                                      ? 'assets/show.png'
                                      : 'assets/hide.png',
                                ),
                              ),
                            ),
                            obscureText: !_loginRegisterProvider.showPassword,
                            validator: (value) {
                              return _loginRegisterProvider.validatePassword(
                                _loginRegisterProvider.passwordController.text
                                    .trim(),
                              );
                            },
                          ),
                          SizedBox(height: 10.h),
                        ],
                      ),
                    ),
                  ),

                  /// submit
                  GestureDetector(
                    onTap: () {
                      if (_loginRegisterProvider.formKey.currentState!
                          .validate()) {
                        if (_loginRegisterProvider.isRegister) {
                          _loginRegisterProvider.register();
                        } else {
                          _loginRegisterProvider.login();
                        }
                      }
                    },

                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20.h,
                        vertical: 10.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(10.h),
                        border: Border.all(width: 1, color: Colors.green),
                      ),
                      child: Text(
                        'Submit',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
