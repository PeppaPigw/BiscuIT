import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:biscuit/user_information.dart';
import 'package:flutter/material.dart';
import 'package:flutter_chat_types/flutter_chat_types.dart' as types;
import 'package:flutter_chat_ui/flutter_chat_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({
    super.key,
    required this.room,
  });

  final types.Room room;

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  UserInformation userinfo = UserInformation();
  List<types.Message> _messages = [];
  bool _isAttachmentUploading = false;
  Timer? _timer;

  final types.User _user = types.User(
    id: 'user-id',
    firstName: 'John',
    lastName: 'Doe',
  );

  @override
  void initState() {
    super.initState();
    _fetchMessages();
    _startPolling();
  }

  @override
  void dispose() {
    _timer?.cancel(); // 页面销毁时取消定时任务
    super.dispose();
  }

  /// 启动定时轮询，每 5 秒刷新一次消息记录
  void _startPolling() {
    _timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      _fetchMessages();
    });
  }

  /// 从 API 获取消息记录
  Future<void> _fetchMessages() async {
    final url =
        Uri.parse('https://47.94.239.171:8080/business/message/query-list');
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'roomId': widget.room.id}),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        setState(() {
          _messages = data.map((item) => _messageFromJson(item)).toList();
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to fetch messages')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error fetching messages')),
      );
    }
  }

  /// 解析从 API 返回的消息
  types.Message _messageFromJson(Map<String, dynamic> json) {
    final author = types.User(
      id: json['author']['id'],
      firstName: json['author']['firstName'],
      lastName: json['author']['lastName'],
    );

    if (json['text'] != null) {
      return types.TextMessage(
        author: author,
        id: json['id'],
        text: json['text'],
        createdAt: json['createdAt'],
      );
    }

    throw UnsupportedError('Unsupported message type');
  }

  /// 发送消息到服务器
  void _handleSendPressed(types.PartialText message) async {
    final textMessage = types.TextMessage(
      author: _user,
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: message.text,
      createdAt: DateTime.now().millisecondsSinceEpoch,
    );

    setState(() {
      _messages.add(textMessage); // 本地更新消息
    });

    // 调用 API 保存消息
    final url = Uri.parse('https://47.94.239.171:8080/business/message/save');
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json', 'token': userinfo.token},
        body: json.encode({
          'roomId': widget.room.id,
          'author': {
            'id': _user.id,
            'firstName': _user.firstName,
            'lastName': _user.lastName
          },
          'text': message.text,
          'createdAt': textMessage.createdAt,
        }),
      );

      if (response.statusCode != 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to send message')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error sending message')),
      );
    }
  }

  void _handleAttachmentPressed() {
    showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext context) => SafeArea(
        child: SizedBox(
          height: 144,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  _handleImageSelection();
                },
                child: const Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Photo'),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Cancel'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleImageSelection() async {
    final result = await ImagePicker().pickImage(
      imageQuality: 70,
      maxWidth: 1440,
      source: ImageSource.gallery,
    );

    if (result != null) {
      _setAttachmentUploading(true);
      final file = File(result.path);
      final size = await file.length();

      final message = types.ImageMessage(
        author: _user,
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        height: 200,
        name: result.name,
        size: size,
        uri: 'mock/image/url',
        // 假定的 URL，可以替换为实际上传逻辑
        width: 200,
        createdAt: DateTime.now().millisecondsSinceEpoch,
      );

      setState(() {
        _messages.add(message);
      });
      _setAttachmentUploading(false);
    }
  }

  void _setAttachmentUploading(bool uploading) {
    setState(() {
      _isAttachmentUploading = uploading;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "对话详情",
          style: GoogleFonts.longCang().copyWith(
            fontWeight: FontWeight.bold,
            fontSize: 30,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.orange[400],
      ),
      body: Chat(
        isAttachmentUploading: _isAttachmentUploading,
        messages: _messages.reversed.toList(),
        onAttachmentPressed: _handleAttachmentPressed,
        onSendPressed: _handleSendPressed,
        user: _user,
      ),
    );
  }
}
