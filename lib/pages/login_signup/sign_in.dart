import 'dart:convert'; // 用于解析 JSON

import 'package:biscuit/pages/login_signup/snackbar.dart'; // 你的 Snackbar 实现
import 'package:biscuit/pages/login_signup/theme.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http; // 引入 http 包

import '../../main_page.dart';
import '../../user_information.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  _SignInState createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  TextEditingController loginEmailController = TextEditingController();
  TextEditingController loginPasswordController = TextEditingController();

  final FocusNode focusNodeEmail = FocusNode();
  final FocusNode focusNodePassword = FocusNode();

  bool _obscureTextPassword = true;

  @override
  void dispose() {
    loginEmailController.dispose();
    loginPasswordController.dispose();
    focusNodeEmail.dispose();
    focusNodePassword.dispose();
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
                  height: 190.0,
                  child: Column(
                    children: <Widget>[
                      _buildTextField(
                        focusNode: focusNodeEmail,
                        controller: loginEmailController,
                        hintText: '用户名',
                        icon: Icons.person,
                        keyboardType: TextInputType.emailAddress,
                        onSubmitted: () => focusNodePassword.requestFocus(),
                      ),
                      _divider(),
                      _buildTextField(
                        focusNode: focusNodePassword,
                        controller: loginPasswordController,
                        hintText: '密码',
                        icon: Icons.lock,
                        obscureText: _obscureTextPassword,
                        onSubmitted: () => _onLoginPressed(),
                        suffixIcon: GestureDetector(
                          onTap: _toggleLogin,
                          child: Icon(
                            _obscureTextPassword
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
              _buildLoginButton(),
            ],
          ),
          Spacer(),
          SizedBox(height: 150)
        ],
      ),
    );
  }

  Widget _buildTextField({
    required FocusNode focusNode,
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    TextInputType? keyboardType,
    bool obscureText = false,
    Widget? suffixIcon,
    void Function()? onSubmitted,
  }) {
    return Padding(
      padding: const EdgeInsets.only(
          top: 20.0, bottom: 20.0, left: 25.0, right: 25.0),
      child: TextField(
        focusNode: focusNode,
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        style: const TextStyle(
            fontFamily: 'WorkSansSemiBold',
            fontSize: 16.0,
            color: Colors.black),
        decoration: InputDecoration(
          border: InputBorder.none,
          icon: Icon(
            icon,
            color: Colors.black,
            size: 22.0,
          ),
          hintText: hintText,
          hintStyle:
              const TextStyle(fontFamily: 'WorkSansSemiBold', fontSize: 17.0),
          suffixIcon: suffixIcon,
        ),
        onSubmitted: (_) {},
      ),
    );
  }

  Widget _divider() {
    return Container(
      width: 250.0,
      height: 1.0,
      color: Colors.grey[400],
    );
  }

  Widget _buildLoginButton() {
    return Container(
      margin: const EdgeInsets.only(top: 170.0),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(5.0)),
        boxShadow: <BoxShadow>[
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
            '登录',
            style: TextStyle(
                color: Colors.white,
                fontSize: 25.0,
                fontFamily: 'WorkSansBold'),
          ),
        ),
        onPressed: _onLoginPressed, // 调用登录处理函数
      ),
    );
  }

  Future<void> _onLoginPressed() async {
    String username = loginEmailController.text.trim();
    String password = loginPasswordController.text.trim();

    // 检查用户名和密码
    if (username.isEmpty || password.isEmpty) {
      CustomSnackBar(context, const Text('请输入用户名和密码'));
      return;
    }

    // 发送 POST 请求
    try {
      final response = await http.post(
        Uri.parse('https://47.94.239.171:8080/user/user/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'userAccount': username,
          'userPassword': password,
        }),
      );

      if (response.statusCode == 200) {
        var result = jsonDecode(response.body);

        UserInformation userInfo = UserInformation()
          ..id = result['id']
          ..token = result["token"]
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
              builder: (context) => (MainPage(
                    isVideoVisible: false,
                  ))),
        );
      } else {
        CustomSnackBar(context, const Text('用户名或密码错误'));
      }
    } catch (e) {
      CustomSnackBar(context, const Text('网络错误，请稍后重试'));
    }
  }

  void _toggleLogin() {
    setState(() {
      _obscureTextPassword = !_obscureTextPassword;
    });
  }
}
