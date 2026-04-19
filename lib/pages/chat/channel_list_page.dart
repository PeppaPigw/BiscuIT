import 'dart:convert';

import 'package:biscuit/user_information.dart';
import 'package:flutter/material.dart';
import 'package:flutter_chat_types/flutter_chat_types.dart' as types;
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;

import 'chat_page.dart';

class ChannelListPage extends StatefulWidget {
  const ChannelListPage({
    Key? key,
  }) : super(key: key);

  @override
  State<ChannelListPage> createState() => _ChannelListPageState();
}

class _ChannelListPageState extends State<ChannelListPage> {
  List<Channel> channels = [];
  UserInformation userinfo = UserInformation();

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchChannels();
  }

  Future<void> _fetchChannels() async {
    final url = Uri.parse(
        'https://47.94.239.171:8080/business/conversation/query-list');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json', 'token': userinfo.token},
      body: json.encode({'userId': userinfo.id}),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      setState(() {
        channels = data.map((item) => Channel.fromJson(item)).toList();
        isLoading = false;
      });
    } else {
      // 处理错误情况
      setState(() {
        isLoading = false;
      });
      // 显示错误信息
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to fetch data')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Align(
          alignment: Alignment.centerLeft,
          child: Text(
            '消息',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : channels.isEmpty
              ? const Center(child: Text('没有数据'))
              : Scrollbar(
                  child: ListView.builder(
                    itemCount: channels.length,
                    itemBuilder: (context, index) {
                      final channel = channels[index];
                      return _channelTileBuilder(context, channel);
                    },
                  ),
                ),
    );
  }

  Widget _channelTileBuilder(BuildContext context, Channel channel) {
    if (channel.isSystemNotification) {
      return Container(
        color: Colors.grey[200],
        padding:
            const EdgeInsets.only(left: 25.0, right: 16, top: 16, bottom: 16),
        child: Row(
          children: [
            Icon(Icons.notifications, color: Colors.orange),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                channel.name,
                style: GoogleFonts.zcoolXiaoWei().copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Colors.black,
                ),
              ),
            ),
          ],
        ),
      );
    }

    final subtitle = channel.lastMessage;
    final opacity = channel.unreadCount > 0 ? 1.0 : 0.5;

    return Container(
      color: Colors.white,
      child: ListTile(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ChatPage(
                room: types.Room(
                  id: 'room-${channel.name}',
                  users: [
                    types.User(id: 'user-id', firstName: '', lastName: ''),
                    types.User(
                        id: 'other-user-id',
                        firstName: channel.name,
                        lastName: ''),
                  ],
                  type: null,
                ),
              ),
            ),
          );
        },
        leading: Stack(
          children: [
            CircleAvatar(
              backgroundImage: AssetImage('assets/avatar_default.png'),
            ),
            if (channel.unreadCount > 0)
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      channel.unreadCount.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
        title: Text(
          channel.name,
          style: TextStyle(
            color: Colors.black.withOpacity(opacity),
          ),
        ),
        subtitle: Text(subtitle),
      ),
    );
  }
}

class Channel {
  final String name;
  final String lastMessage;
  final int unreadCount;
  final bool isSystemNotification;

  Channel({
    required this.name,
    required this.lastMessage,
    required this.unreadCount,
    required this.isSystemNotification,
  });

  factory Channel.fromJson(Map<String, dynamic> json) {
    return Channel(
      name: json['name'] as String,
      lastMessage: json['lastMessage'] as String,
      unreadCount: json['unreadCount'] as int,
      isSystemNotification: json['isSystemNotification'] as bool,
    );
  }
}
