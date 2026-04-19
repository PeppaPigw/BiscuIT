import 'package:biscuit/pages/chat/channel_list_page.dart';
import 'package:biscuit/pages/find/find_page.dart';
import 'package:biscuit/pages/home/home_page.dart';
import 'package:biscuit/pages/profile/profile_page.dart';
import 'package:biscuit/pages/sell/sell_page.dart';
import 'package:flutter/material.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';
import 'package:video_player/video_player.dart';

class MainPage extends StatefulWidget {
  static final title = 'BiscuIT';
  final bool isVideoVisible; // 通过构造函数接收这个参数

  MainPage({required this.isVideoVisible, Key? key}) : super(key: key);

  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  var _currentIndex = 0;
  final List<Widget> _pages = [
    HomePage(),
    FindPage(),
    SellPage(),
    ChannelListPage(),
    ProfilePage()
  ];
  VideoPlayerController? _controller; // 改为可为空

  bool _isVideoVisible = false;

  void _initializeVideoPlayer() {
    _controller = VideoPlayerController.asset('assets/video/BiscuIT.mp4')
      ..initialize().then((_) {
        setState(() {
          _controller!.play();
        });

        _controller!.addListener(() {
          if (_controller!.value.position >= _controller!.value.duration) {
            setState(() {
              _isVideoVisible = false;
            });
            _controller!.dispose();
            _controller = null;

            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                  builder: (context) => MainPage(
                        isVideoVisible: false,
                      )),
            );
          }
        });
      });
  }

  @override
  void initState() {
    super.initState();
    _isVideoVisible = widget.isVideoVisible;
    if (_isVideoVisible) {
      _initializeVideoPlayer();
    }
  }

  @override
  void dispose() {
    _controller?.dispose(); // 确保控制器存在时才释放
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: MainPage.title,
      theme: ThemeData(
        primarySwatch: Colors.yellow,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: Scaffold(
        body: Stack(
          children: [
            _pages[_currentIndex], // 主要内容
            if (_isVideoVisible) // 根据状态变量决定是否显示视频
              Positioned.fill(
                child: Container(
                  color: Colors.black.withOpacity(0.5), // 半透明背景
                  child: Center(
                    child:
                        _controller != null && _controller!.value.isInitialized
                            ? AspectRatio(
                                aspectRatio: _controller!.value.aspectRatio,
                                child: VideoPlayer(_controller!),
                              )
                            : CircularProgressIndicator(), // 加载指示器
                  ),
                ),
              ),
          ],
        ),
        bottomNavigationBar: SalomonBottomBar(
          currentIndex: _currentIndex,
          onTap: (i) => setState(() => _currentIndex = i),
          items: [
            SalomonBottomBarItem(
              icon: Icon(Icons.home),
              title: Text("首页"),
              selectedColor: Colors.purple,
            ),
            SalomonBottomBarItem(
              icon: Icon(Icons.search_rounded),
              title: Text("发现"),
              selectedColor: Colors.blue,
            ),
            SalomonBottomBarItem(
              icon: Icon(Icons.shop),
              title: Text("卖闲置"),
              selectedColor: Colors.pink,
            ),
            SalomonBottomBarItem(
              icon: Icon(Icons.chat_outlined),
              title: Text("消息"),
              selectedColor: Colors.orange,
            ),
            SalomonBottomBarItem(
              icon: Icon(Icons.person),
              title: Text("我的"),
              selectedColor: Colors.teal,
            ),
          ],
        ),
      ),
    );
  }
}
