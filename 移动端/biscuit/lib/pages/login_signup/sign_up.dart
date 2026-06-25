import 'dart:convert';

import 'package:biscuit/pages/login_signup/snackbar.dart';
import 'package:biscuit/pages/login_signup/theme.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../main_page.dart';
import '../../user_information.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  _SignUpState createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final FocusNode focusNodePassword = FocusNode();
  final FocusNode focusNodeConfirmPassword = FocusNode();
  final FocusNode focusNodeEmail = FocusNode();
  final FocusNode focusNodeName = FocusNode();

  bool _obscureTextPassword = true;
  bool _obscureTextConfirmPassword = true;

  final TextEditingController signupEmailController = TextEditingController();
  final TextEditingController signupNameController = TextEditingController();
  final TextEditingController signupPasswordController =
      TextEditingController();
  final TextEditingController signupConfirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    focusNodePassword.dispose();
    focusNodeConfirmPassword.dispose();
    focusNodeEmail.dispose();
    focusNodeName.dispose();

    // Dispose controllers to avoid memory leaks
    signupEmailController.dispose();
    signupNameController.dispose();
    signupPasswordController.dispose();
    signupConfirmPasswordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 23.0),
      child: Column(
        children: <Widget>[
          Stack(
            alignment: Alignment.topCenter,
            children: <Widget>[
              Card(
                elevation: 2.0,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Container(
                  width: 300.0,
                  height: 360.0,
                  child: Column(
                    children: <Widget>[
                      _buildTextField(
                        focusNode: focusNodeName,
                        controller: signupNameController,
                        hintText: '昵称',
                        icon: Icons.badge,
                        textInputAction: TextInputAction.next,
                        onSubmitted: (_) => focusNodeEmail.requestFocus(),
                      ),
                      _buildDivider(),
                      _buildTextField(
                        focusNode: focusNodeEmail,
                        controller: signupEmailController,
                        hintText: '用户名',
                        icon: Icons.person,
                        textInputAction: TextInputAction.next,
                        onSubmitted: (_) => focusNodePassword.requestFocus(),
                      ),
                      _buildDivider(),
                      _buildTextField(
                        focusNode: focusNodePassword,
                        controller: signupPasswordController,
                        hintText: '密码',
                        icon: Icons.lock,
                        obscureText: _obscureTextPassword,
                        textInputAction: TextInputAction.next,
                        onSubmitted: (_) =>
                            focusNodeConfirmPassword.requestFocus(),
                        suffixIcon: GestureDetector(
                          onTap: _toggleSignup,
                          child: Icon(
                            _obscureTextPassword
                                ? Icons.visibility
                                : Icons.visibility_off,
                            size: 15.0,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      _buildDivider(),
                      _buildTextField(
                        focusNode: focusNodeConfirmPassword,
                        controller: signupConfirmPasswordController,
                        hintText: '确认密码',
                        icon: Icons.vpn_key,
                        obscureText: _obscureTextConfirmPassword,
                        textInputAction: TextInputAction.done,
                        onSubmitted: (_) => _toggleSignUpButton(),
                        suffixIcon: GestureDetector(
                          onTap: _toggleSignupConfirm,
                          child: Icon(
                            _obscureTextConfirmPassword
                                ? Icons.visibility
                                : Icons.visibility_off,
                            size: 15.0,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              _buildSignUpButton(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required FocusNode focusNode,
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    bool obscureText = false,
    TextInputAction? textInputAction,
    void Function(String)? onSubmitted,
    Widget? suffixIcon,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 25.0),
      child: TextField(
        focusNode: focusNode,
        controller: controller,
        obscureText: obscureText,
        textInputAction: textInputAction,
        style: const TextStyle(
          fontFamily: 'WorkSansSemiBold',
          fontSize: 16.0,
          color: Colors.black,
        ),
        decoration: InputDecoration(
          border: InputBorder.none,
          icon: Icon(icon, color: Colors.black),
          hintText: hintText,
          hintStyle: const TextStyle(
            fontFamily: 'WorkSansSemiBold',
            fontSize: 16.0,
          ),
          suffixIcon: suffixIcon,
        ),
        onSubmitted: onSubmitted,
      ),
    );
  }

  Widget _buildDivider() {
    return const Divider(
      height: 1.0,
      thickness: 1.0,
      color: Colors.grey,
    );
  }

  Widget _buildSignUpButton() {
    return Container(
      margin: const EdgeInsets.only(top: 340.0),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(5.0)),
        boxShadow: [
          BoxShadow(
            color: CustomTheme.loginGradientStart,
            offset: Offset(1.0, 6.0),
            blurRadius: 20.0,
          ),
          BoxShadow(
            color: CustomTheme.loginGradientEnd,
            offset: Offset(1.0, 6.0),
            blurRadius: 20.0,
          ),
        ],
        gradient: LinearGradient(
          colors: <Color>[
            CustomTheme.loginGradientEnd,
            CustomTheme.loginGradientStart
          ],
          begin: FractionalOffset(0.2, 0.2),
          end: FractionalOffset(1.0, 1.0),
          stops: <double>[0.0, 1.0],
          tileMode: TileMode.clamp,
        ),
      ),
      child: MaterialButton(
        highlightColor: Colors.transparent,
        splashColor: CustomTheme.loginGradientEnd,
        child: const Padding(
          padding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 42.0),
          child: Text(
            '注册',
            style: TextStyle(
              color: Colors.white,
              fontSize: 25.0,
              fontFamily: 'WorkSansBold',
            ),
          ),
        ),
        onPressed: _toggleSignUpButton,
      ),
    );
  }

  void _toggleSignUpButton() {
    if (signupPasswordController.text == signupConfirmPasswordController.text) {
      _registerUser(); // 调用注册函数
    } else {
      CustomSnackBar(context, const Text('密码不一致'));
    }
  }

  Future<void> _registerUser() async {
    final String apiUrl = 'https://47.94.239.171:8080/user/user/register';

    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: jsonEncode(<String, String>{
          'username': signupEmailController.text,
          'nickname': signupNameController.text,
          'password': signupPasswordController.text,
        }),
      );

      if (response.statusCode == 200) {
        _loginUser();
      } else {
        // 注册失败，显示错误信息
        CustomSnackBar(context, const Text('注册失败，请重试'));
      }
    } catch (e) {
      // 捕获异常并显示错误信息
      CustomSnackBar(context, const Text('网络错误，请检查连接'));
    }
  }

  Future<void> _loginUser() async {
    final String loginUrl = 'https://47.94.239.171:8080/user/user/login';

    try {
      final response = await http.post(
        Uri.parse(loginUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'userAccount': signupEmailController.text,
          'userPassword': signupPasswordController.text,
        }),
      );

      if (response.statusCode == 200) {
        var result = jsonDecode(response.body);

        UserInformation userInfo = UserInformation()
          ..id = result['id']
          ..token = result['token']
          ..userAccount = result['userAccount']
          ..userPassword = result['userPassword']
          ..userName = result['userName']
          ..userAvatar = result['userAvatar']
          ..userProfile = result['userProfile']
          ..userSignature = result['userSignature']
          ..userExperience = result['userExperience']
          ..userLevel = result['userLevel']
          ..userRole = result['userRole'];

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => MainPage(
              isVideoVisible: false,
            ),
          ),
        );
      } else {
        // 登录失败，显示错误信息
        CustomSnackBar(context, const Text('登录失败，请检查用户名或密码'));
      }
    } catch (e) {
      CustomSnackBar(context, const Text('网络错误，请检查连接'));
    }
  }

  void _toggleSignup() {
    setState(() {
      _obscureTextPassword = !_obscureTextPassword;
    });
  }

  void _toggleSignupConfirm() {
    setState(() {
      _obscureTextConfirmPassword = !_obscureTextConfirmPassword;
    });
  }
}
