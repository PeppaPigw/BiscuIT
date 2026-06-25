import 'package:biscuit/pages/Itemlist/item_list_page.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FindPage extends StatefulWidget {
  @override
  _FindPageState createState() => _FindPageState();
}

class _FindPageState extends State<FindPage> {
  int? _expandedIndex;
  final List<Map<String, dynamic>> data = [
    {
      'title': '数码产品',
      "icon": Icons.phone_iphone,
      'sub_titles': [
        {
          'sub_title': '手机',
          'items': [
            {'title': '苹果手机', 'imagePath': 'assets/findpage/1.png'},
            {'title': '三星手机', 'imagePath': 'assets/findpage/2.png'},
            {'title': '华为手机', 'imagePath': 'assets/findpage/3.png'},
            {'title': '小米手机', 'imagePath': 'assets/findpage/4.png'},
            {'title': '一加手机', 'imagePath': 'assets/findpage/5.png'},
            {'title': '荣耀手机', 'imagePath': 'assets/findpage/6.png'},
            {'title': 'OPPO 手机', 'imagePath': 'assets/findpage/7.png'},
            {'title': 'VIVO 手机', 'imagePath': 'assets/findpage/8.png'},
            {'title': 'Realme 手机', 'imagePath': 'assets/findpage/9.png'},
            {'title': 'IQOO 手机', 'imagePath': 'assets/findpage/10.png'},
            {'title': '其他手机', 'imagePath': 'assets/findpage/11.png'},
          ]
        },
        {
          'sub_title': '电脑',
          'items': [
            {'title': '办公本', 'imagePath': 'assets/findpage/12.png'},
            {'title': '平板电脑', 'imagePath': 'assets/findpage/13.png'},
            {'title': '游戏本', 'imagePath': 'assets/findpage/14.png'},
            {'title': '轻薄本', 'imagePath': 'assets/findpage/15.png'},
            {'title': '台式机', 'imagePath': 'assets/findpage/16.png'},
            {'title': '其他电脑', 'imagePath': 'assets/findpage/17.png'},
          ]
        },
        {
          'sub_title': '影音数码',
          'items': [
            {'title': '蓝牙耳机', 'imagePath': 'assets/findpage/18.png'},
            {'title': '有线耳机', 'imagePath': 'assets/findpage/19.png'},
            {'title': '音响', 'imagePath': 'assets/findpage/20.png'},
            {'title': '收音机', 'imagePath': 'assets/findpage/21.png'},
            {'title': '录音笔', 'imagePath': 'assets/findpage/22.png'},
            {'title': '麦克风', 'imagePath': 'assets/findpage/23.png'},
            {'title': '其他影音', 'imagePath': 'assets/findpage/24.png'},
          ]
        },
        {
          'sub_title': '智能设备',
          'items': [
            {'title': '智能手表', 'imagePath': 'assets/findpage/25.png'},
            {'title': '智能音箱', 'imagePath': 'assets/findpage/26.png'},
            {'title': '智能手环', 'imagePath': 'assets/findpage/27.png'},
            {'title': 'VR/AR', 'imagePath': 'assets/findpage/28.png'},
            {'title': '无人机', 'imagePath': 'assets/findpage/29.png'},
            {'title': '智能机器人', 'imagePath': 'assets/findpage/30.png'},
            {'title': '电子词典', 'imagePath': 'assets/findpage/31.png'},
            {'title': '翻译机', 'imagePath': 'assets/findpage/32.png'},
            {'title': '电子书', 'imagePath': 'assets/findpage/33.png'},
            {'title': '其他智能设备', 'imagePath': 'assets/findpage/34.png'},
            {'title': '学习机', 'imagePath': 'assets/findpage/35.png'},
          ]
        },
        {
          'sub_title': '摄影设备',
          'items': [
            {'title': '拍立得', 'imagePath': 'assets/findpage/36.png'},
            {'title': '单反相机', 'imagePath': 'assets/findpage/37.png'},
            {'title': 'CCD', 'imagePath': 'assets/findpage/38.png'},
            {'title': '数码相机', 'imagePath': 'assets/findpage/39.png'},
            {'title': '微单相机', 'imagePath': 'assets/findpage/40.png'},
            {'title': '胶卷相机', 'imagePath': 'assets/findpage/41.png'},
            {'title': '镜头', 'imagePath': 'assets/findpage/42.png'},
            {'title': '其他摄影设备', 'imagePath': 'assets/findpage/43.png'},
          ]
        },
        {
          'sub_title': '电脑配件',
          'items': [
            {'title': '键盘', 'imagePath': 'assets/findpage/44.png'},
            {'title': '鼠标', 'imagePath': 'assets/findpage/45.png'},
            {'title': '显示器', 'imagePath': 'assets/findpage/46.png'},
            {'title': 'CPU', 'imagePath': 'assets/findpage/47.png'},
            {'title': '显卡', 'imagePath': 'assets/findpage/48.png'},
            {'title': '硬盘', 'imagePath': 'assets/findpage/49.png'},
            {'title': '内存', 'imagePath': 'assets/findpage/50.png'},
            {'title': '机箱', 'imagePath': 'assets/findpage/51.png'},
            {'title': '散热器', 'imagePath': 'assets/findpage/52.png'},
            {'title': '电源', 'imagePath': 'assets/findpage/53.png'},
            {'title': 'U 盘', 'imagePath': 'assets/findpage/54.png'},
            {'title': '摄像头', 'imagePath': 'assets/findpage/55.png'},
            {'title': '其他电脑配件', 'imagePath': 'assets/findpage/56.png'},
          ]
        },
        {
          'sub_title': '数码配件',
          'items': [
            {'title': '手机壳', 'imagePath': 'assets/findpage/57.png'},
            {'title': '充电宝', 'imagePath': 'assets/findpage/58.png'},
            {'title': '移动硬盘', 'imagePath': 'assets/findpage/59.png'},
            {'title': '贴膜', 'imagePath': 'assets/findpage/60.png'},
            {'title': '数据线', 'imagePath': 'assets/findpage/61.png'},
            {'title': '存储卡', 'imagePath': 'assets/findpage/62.png'},
            {'title': '胶片胶卷', 'imagePath': 'assets/findpage/63.png'},
            {'title': '相纸', 'imagePath': 'assets/findpage/64.png'},
            {'title': '其他数码配件', 'imagePath': 'assets/findpage/65.png'},
          ]
        },
        {
          'sub_title': '办公设备',
          'items': [
            {'title': '打印机', 'imagePath': 'assets/findpage/66.png'},
            {'title': '投影仪', 'imagePath': 'assets/findpage/67.png'},
            {'title': '其他办公设备', 'imagePath': 'assets/findpage/68.png'},
          ]
        },
        {
          'sub_title': '网络设备',
          'items': [
            {'title': '路由器', 'imagePath': 'assets/findpage/69.png'},
            {'title': '宽带', 'imagePath': 'assets/findpage/70.png'},
            {'title': '随身 WiFi', 'imagePath': 'assets/findpage/71.png'},
            {'title': '交换机', 'imagePath': 'assets/findpage/72.png'},
            {'title': 'NAS', 'imagePath': 'assets/findpage/73.png'},
            {'title': '光纤网线', 'imagePath': 'assets/findpage/74.png'},
            {'title': '网卡', 'imagePath': 'assets/findpage/75.png'},
            {'title': '其他网络设备', 'imagePath': 'assets/findpage/76.png'},
          ]
        },
      ]
    },
    {
      "title": "服饰",
      "icon": Icons.checkroom,
      "sub_titles": [
        {
          "sub_title": "女装",
          "items": [
            {"title": "连衣裙", "imagePath": "assets/findpage/77.png"},
            {"title": "半身裙", "imagePath": "assets/findpage/78.png"},
            {"title": "女士 T 桖", "imagePath": "assets/findpage/79.png"},
            {"title": "女士衬衫", "imagePath": "assets/findpage/80.png"},
            {"title": "女士西装", "imagePath": "assets/findpage/81.png"},
            {"title": "女士风衣", "imagePath": "assets/findpage/82.png"},
            {"title": "女裤", "imagePath": "assets/findpage/83.png"},
            {"title": "女士外套", "imagePath": "assets/findpage/84.png"},
            {"title": "女士毛衣", "imagePath": "assets/findpage/85.png"},
            {"title": "女士卫衣", "imagePath": "assets/findpage/86.png"},
            {"title": "其他女装", "imagePath": "assets/findpage/87.png"}
          ]
        },
        {
          "sub_title": "女鞋",
          "items": [
            {"title": "女式拖鞋", "imagePath": "assets/findpage/88.png"},
            {"title": "女士老爹鞋", "imagePath": "assets/findpage/89.png"},
            {"title": "高跟鞋", "imagePath": "assets/findpage/90.png"},
            {"title": "女士凉鞋", "imagePath": "assets/findpage/91.png"},
            {"title": "女士皮鞋", "imagePath": "assets/findpage/92.png"},
            {"title": "女士休闲鞋", "imagePath": "assets/findpage/93.png"},
            {"title": "女士雨靴", "imagePath": "assets/findpage/94.png"},
            {"title": "女靴", "imagePath": "assets/findpage/95.png"},
            {"title": "女士运动鞋", "imagePath": "assets/findpage/96.png"},
            {"title": "其他女鞋", "imagePath": "assets/findpage/97.png"}
          ]
        },
        {
          "sub_title": "男装",
          "items": [
            {"title": "男士卫衣", "imagePath": "assets/findpage/98.png"},
            {"title": "男士 T 桖", "imagePath": "assets/findpage/99.png"},
            {"title": "男士衬衫", "imagePath": "assets/findpage/100.png"},
            {"title": "男士夹克", "imagePath": "assets/findpage/101.png"},
            {"title": "男士西装", "imagePath": "assets/findpage/102.png"},
            {"title": "男士棉衣", "imagePath": "assets/findpage/103.png"},
            {"title": "男士裤装", "imagePath": "assets/findpage/104.png"},
            {"title": "男士 POLO 衫", "imagePath": "assets/findpage/105.png"},
            {"title": "男士休闲裤", "imagePath": "assets/findpage/106.png"},
            {"title": "男士针织衫", "imagePath": "assets/findpage/107.png"},
            {"title": "其他男装", "imagePath": "assets/findpage/108.png"}
          ]
        },
        {
          "sub_title": "男鞋",
          "items": [
            {"title": "男士皮鞋", "imagePath": "assets/findpage/109.png"},
            {"title": "男士休闲鞋", "imagePath": "assets/findpage/110.png"},
            {"title": "男士运动鞋", "imagePath": "assets/findpage/111.png"},
            {"title": "男士拖鞋", "imagePath": "assets/findpage/112.png"},
            {"title": "男士凉鞋", "imagePath": "assets/findpage/113.png"},
            {"title": "男士雨靴", "imagePath": "assets/findpage/114.png"},
            {"title": "男靴", "imagePath": "assets/findpage/115.png"},
            {"title": "其他男鞋", "imagePath": "assets/findpage/116.png"}
          ]
        },
        {
          "sub_title": "内衣",
          "items": [
            {"title": "家居服", "imagePath": "assets/findpage/117.png"},
            {"title": "睡衣", "imagePath": "assets/findpage/118.png"},
            {"title": "船袜", "imagePath": "assets/findpage/119.png"},
            {"title": "连裤袜", "imagePath": "assets/findpage/120.png"},
            {"title": "吊带背心", "imagePath": "assets/findpage/121.png"},
            {"title": "塑身衣", "imagePath": "assets/findpage/122.png"},
            {"title": "丝袜", "imagePath": "assets/findpage/123.png"},
            {"title": "其他内衣", "imagePath": "assets/findpage/124.png"}
          ]
        },
        {
          "sub_title": "箱包手表",
          "items": [
            {"title": "旅行箱", "imagePath": "assets/findpage/125.png"},
            {"title": "钱包", "imagePath": "assets/findpage/126.png"},
            {"title": "双肩包", "imagePath": "assets/findpage/127.png"},
            {"title": "斜挎包", "imagePath": "assets/findpage/128.png"},
            {"title": "皮包", "imagePath": "assets/findpage/129.png"},
            {"title": "机械手表", "imagePath": "assets/findpage/130.png"},
            {"title": "石英手表", "imagePath": "assets/findpage/131.png"},
            {"title": "电子手表", "imagePath": "assets/findpage/132.png"},
            {"title": "户外手表", "imagePath": "assets/findpage/133.png"},
            {"title": "其他箱包手表", "imagePath": "assets/findpage/134.png"}
          ]
        },
        {
          "sub_title": "首饰配饰",
          "items": [
            {"title": "太阳镜", "imagePath": "assets/findpage/135.png"},
            {"title": "帽子", "imagePath": "assets/findpage/136.png"},
            {"title": "胸针", "imagePath": "assets/findpage/137.png"},
            {"title": "围巾", "imagePath": "assets/findpage/138.png"},
            {"title": "手套", "imagePath": "assets/findpage/139.png"},
            {"title": "项链", "imagePath": "assets/findpage/140.png"},
            {"title": "项坠", "imagePath": "assets/findpage/141.png"},
            {"title": "手镯", "imagePath": "assets/findpage/142.png"},
            {"title": "戒指", "imagePath": "assets/findpage/143.png"},
            {"title": "耳饰", "imagePath": "assets/findpage/144.png"},
            {"title": "腰带", "imagePath": "assets/findpage/145.png"},
            {"title": "其他首饰配饰", "imagePath": "assets/findpage/146.png"}
          ]
        },
        {
          "sub_title": "运动服饰",
          "items": [
            {"title": "羽毛球鞋", "imagePath": "assets/findpage/147.png"},
            {"title": "足球鞋", "imagePath": "assets/findpage/148.png"},
            {"title": "篮球鞋", "imagePath": "assets/findpage/149.png"},
            {"title": "跑步鞋", "imagePath": "assets/findpage/150.png"},
            {"title": "休闲鞋", "imagePath": "assets/findpage/151.png"},
            {"title": "泳衣", "imagePath": "assets/findpage/152.png"},
            {"title": "运动 T 桖", "imagePath": "assets/findpage/153.png"},
            {"title": "运动短裤", "imagePath": "assets/findpage/154.png"},
            {"title": "运动背心", "imagePath": "assets/findpage/155.png"},
            {"title": "篮球服", "imagePath": "assets/findpage/156.png"},
            {"title": "足球服", "imagePath": "assets/findpage/157.png"},
            {"title": "棒球服", "imagePath": "assets/findpage/158.png"},
            {"title": "瑜伽服", "imagePath": "assets/findpage/159.png"},
            {"title": "其他运动服饰", "imagePath": "assets/findpage/160.png"}
          ]
        },
        {
          "sub_title": "户外设备",
          "items": [
            {"title": "帐篷", "imagePath": "assets/findpage/161.png"},
            {"title": "露营桌椅", "imagePath": "assets/findpage/162.png"},
            {"title": "钓竿", "imagePath": "assets/findpage/163.png"},
            {"title": "防晒衣", "imagePath": "assets/findpage/164.png"},
            {"title": "望远镜", "imagePath": "assets/findpage/165.png"},
            {"title": "户外休闲鞋", "imagePath": "assets/findpage/166.png"},
            {"title": "登山鞋", "imagePath": "assets/findpage/167.png"},
            {"title": "滑雪装备", "imagePath": "assets/findpage/168.png"},
            {"title": "其他户外设备", "imagePath": "assets/findpage/169.png"}
          ]
        },
        {
          "sub_title": "运动器械",
          "items": [
            {"title": "羽毛球拍", "imagePath": "assets/findpage/170.png"},
            {"title": "台球杆", "imagePath": "assets/findpage/171.png"},
            {"title": "哑铃", "imagePath": "assets/findpage/172.png"},
            {"title": "瑜伽垫", "imagePath": "assets/findpage/173.png"},
            {"title": "网球拍", "imagePath": "assets/findpage/174.png"},
            {"title": "篮球", "imagePath": "assets/findpage/175.png"},
            {"title": "筋膜枪", "imagePath": "assets/findpage/176.png"},
            {"title": "滑板", "imagePath": "assets/findpage/177.png"},
            {"title": "其他运动器械", "imagePath": "assets/findpage/178.png"}
          ]
        }
      ]
    },
    {
      'title': '卡券会员',
      "icon": Icons.confirmation_number,
      'sub_titles': [
        {
          'sub_title': '餐饮美食',
          'items': [
            {'title': '麦当劳', 'imagePath': 'assets/findpage/179.png'},
            {'title': '奶茶券', 'imagePath': 'assets/findpage/180.png'},
            {'title': '咖啡券', 'imagePath': 'assets/findpage/181.png'},
            {'title': '肯德基', 'imagePath': 'assets/findpage/182.png'},
            {'title': '必胜客', 'imagePath': 'assets/findpage/183.png'},
            {'title': '火锅券', 'imagePath': 'assets/findpage/184.png'},
            {'title': '外卖券', 'imagePath': 'assets/findpage/185.png'},
            {'title': '其他餐饮美食', 'imagePath': 'assets/findpage/186.png'},
          ]
        },
        {
          'sub_title': '会员账号',
          'items': [
            {'title': '视频会员', 'imagePath': 'assets/findpage/187.png'},
            {'title': '网盘会员', 'imagePath': 'assets/findpage/188.png'},
            {'title': '音乐会员', 'imagePath': 'assets/findpage/189.png'},
            {'title': '音频会员', 'imagePath': 'assets/findpage/190.png'},
            {'title': '读书会员', 'imagePath': 'assets/findpage/191.png'},
            {'title': '话费充值', 'imagePath': 'assets/findpage/192.png'},
            {'title': '游戏账号', 'imagePath': 'assets/findpage/193.png'},
            {'title': '其他会员账号', 'imagePath': 'assets/findpage/194.png'},
          ]
        },
        {
          'sub_title': '便民服务',
          'items': [
            {'title': '购物代金卡', 'imagePath': 'assets/findpage/195.png'},
            {'title': '话费充值', 'imagePath': 'assets/findpage/196.png'},
            {'title': '健身卡', 'imagePath': 'assets/findpage/197.png'},
            {'title': '游泳卡', 'imagePath': 'assets/findpage/198.png'},
            {'title': '电影票', 'imagePath': 'assets/findpage/199.png'},
            {'title': '网约车券', 'imagePath': 'assets/findpage/200.png'},
            {'title': '演出门票', 'imagePath': 'assets/findpage/201.png'},
            {'title': '景点门票', 'imagePath': 'assets/findpage/202.png'},
            {'title': '其他便民服务', 'imagePath': 'assets/findpage/203.png'},
          ]
        },
      ]
    },
    {
      'title': '潮玩',
      "icon": Icons.toys,
      'sub_titles': [
        {
          'sub_title': '手办模玩',
          'items': [
            {'title': '手办', 'imagePath': 'assets/findpage/204.png'},
            {'title': '盲盒', 'imagePath': 'assets/findpage/205.png'},
            {'title': '高达模型', 'imagePath': 'assets/findpage/206.png'},
            {'title': '娃娃', 'imagePath': 'assets/findpage/207.png'},
            {'title': '棋牌桌游', 'imagePath': 'assets/findpage/208.png'},
            {'title': '吧唧', 'imagePath': 'assets/findpage/209.png'},
            {'title': '明星小卡', 'imagePath': 'assets/findpage/210.png'},
            {'title': '车模', 'imagePath': 'assets/findpage/211.png'},
            {'title': '人偶公仔', 'imagePath': 'assets/findpage/212.png'},
            {'title': '扭蛋', 'imagePath': 'assets/findpage/213.png'},
            {'title': '痛包', 'imagePath': 'assets/findpage/214.png'},
            {'title': '其他手办模玩', 'imagePath': 'assets/findpage/215.png'},
          ]
        },
        {
          'sub_title': '四坑',
          'items': [
            {'title': 'Cosplay', 'imagePath': 'assets/findpage/216.png'},
            {'title': '汉服', 'imagePath': 'assets/findpage/217.png'},
            {'title': 'Lolita', 'imagePath': 'assets/findpage/218.png'},
            {'title': 'JK', 'imagePath': 'assets/findpage/219.png'},
            {'title': '其他二次元', 'imagePath': 'assets/findpage/220.png'},
          ]
        },
        {
          'sub_title': '钱币邮票',
          'items': [
            {'title': '纪念币', 'imagePath': 'assets/findpage/221.png'},
            {'title': '邮票', 'imagePath': 'assets/findpage/222.png'},
            {'title': '其他钱币邮票', 'imagePath': 'assets/findpage/223.png'},
          ]
        },
        {
          'sub_title': '书画',
          'items': [
            {'title': '国画', 'imagePath': 'assets/findpage/224.png'},
            {'title': '素描', 'imagePath': 'assets/findpage/225.png'},
            {'title': '毛笔', 'imagePath': 'assets/findpage/226.png'},
            {'title': '水彩', 'imagePath': 'assets/findpage/227.png'},
            {'title': '版画', 'imagePath': 'assets/findpage/228.png'},
            {'title': '印章', 'imagePath': 'assets/findpage/229.png'},
            {'title': '书法', 'imagePath': 'assets/findpage/230.png'},
            {'title': '其他书画', 'imagePath': 'assets/findpage/231.png'},
          ]
        },
        {
          'sub_title': '手工艺品',
          'items': [
            {'title': '葫芦', 'imagePath': 'assets/findpage/232.png'},
            {'title': '手串', 'imagePath': 'assets/findpage/233.png'},
            {'title': '紫檀', 'imagePath': 'assets/findpage/234.png'},
            {'title': '刺绣', 'imagePath': 'assets/findpage/235.png'},
            {'title': '脸谱', 'imagePath': 'assets/findpage/236.png'},
            {'title': '面具', 'imagePath': 'assets/findpage/237.png'},
            {'title': '其他手工艺品', 'imagePath': 'assets/findpage/238.png'},
          ]
        },
        {
          'sub_title': '礼品节庆',
          'items': [
            {'title': '灯笼', 'imagePath': 'assets/findpage/239.png'},
            {'title': '气球', 'imagePath': 'assets/findpage/240.png'},
            {'title': '剪纸', 'imagePath': 'assets/findpage/241.png'},
            {'title': '中国结', 'imagePath': 'assets/findpage/242.png'},
            {'title': '灯带', 'imagePath': 'assets/findpage/243.png'},
            {'title': '其他礼品节庆', 'imagePath': 'assets/findpage/244.png'},
          ]
        },
      ]
    },
    {
      'title': '美妆个护',
      "icon": Icons.face_2,
      'sub_titles': [
        {
          'sub_title': '彩妆',
          'items': [
            {'title': '口红', 'imagePath': 'assets/findpage/245.png'},
            {'title': '粉底', 'imagePath': 'assets/findpage/246.png'},
            {'title': '高光', 'imagePath': 'assets/findpage/247.png'},
            {'title': '眼影', 'imagePath': 'assets/findpage/248.png'},
            {'title': '腮红', 'imagePath': 'assets/findpage/249.png'},
            {'title': '遮瑕', 'imagePath': 'assets/findpage/250.png'},
            {'title': '粉饼', 'imagePath': 'assets/findpage/251.png'},
            {'title': '气垫', 'imagePath': 'assets/findpage/252.png'},
            {'title': '散粉', 'imagePath': 'assets/findpage/253.png'},
            {'title': '卸妆油', 'imagePath': 'assets/findpage/254.png'},
            {'title': '假睫毛', 'imagePath': 'assets/findpage/255.png'},
            {'title': '唇釉', 'imagePath': 'assets/findpage/256.png'},
            {'title': '化妆刷', 'imagePath': 'assets/findpage/257.png'},
            {'title': '其他彩妆', 'imagePath': 'assets/findpage/258.png'},
          ]
        },
        {
          'sub_title': '香水',
          'items': [
            {'title': '男士香水', 'imagePath': 'assets/findpage/259.png'},
            {'title': '女士香水', 'imagePath': 'assets/findpage/260.png'},
            {'title': '中性香水', 'imagePath': 'assets/findpage/261.png'},
            {'title': '其他香水', 'imagePath': 'assets/findpage/262.png'},
          ]
        },
        {
          'sub_title': '护肤',
          'items': [
            {'title': '面膜', 'imagePath': 'assets/findpage/263.png'},
            {'title': '牙膏', 'imagePath': 'assets/findpage/264.png'},
            {'title': '身体乳', 'imagePath': 'assets/findpage/265.png'},
            {'title': '面霜', 'imagePath': 'assets/findpage/266.png'},
            {'title': '水乳', 'imagePath': 'assets/findpage/267.png'},
            {'title': '精华', 'imagePath': 'assets/findpage/268.png'},
            {'title': '化妆水', 'imagePath': 'assets/findpage/269.png'},
            {'title': '洗面奶', 'imagePath': 'assets/findpage/270.png'},
            {'title': '眼霜', 'imagePath': 'assets/findpage/271.png'},
            {'title': '防晒衣', 'imagePath': 'assets/findpage/272.png'},
            {'title': '唇膏', 'imagePath': 'assets/findpage/273.png'},
            {'title': '其他护肤', 'imagePath': 'assets/findpage/274.png'},
          ]
        },
      ]
    },
    {
      'title': '食品',
      "icon": Icons.restaurant,
      'sub_titles': [
        {
          'sub_title': '休闲食品',
          'items': [
            {'title': '饼干', 'imagePath': 'assets/findpage/275.png'},
            {'title': '蛋糕', 'imagePath': 'assets/findpage/276.png'},
            {'title': '面包', 'imagePath': 'assets/findpage/277.png'},
            {'title': '卤味', 'imagePath': 'assets/findpage/278.png'},
            {'title': '坚果', 'imagePath': 'assets/findpage/279.png'},
            {'title': '糖巧克力', 'imagePath': 'assets/findpage/280.png'},
            {'title': '肉干', 'imagePath': 'assets/findpage/281.png'},
            {'title': '干果', 'imagePath': 'assets/findpage/282.png'},
            {'title': '膨化食品', 'imagePath': 'assets/findpage/283.png'},
            {'title': '方便食品', 'imagePath': 'assets/findpage/284.png'},
            {'title': '其他休闲食品', 'imagePath': 'assets/findpage/285.png'},
          ]
        },
        {
          'sub_title': '饮料冲剂',
          'items': [
            {'title': '牛奶', 'imagePath': 'assets/findpage/286.png'},
            {'title': '咖啡', 'imagePath': 'assets/findpage/287.png'},
            {'title': '功能饮料', 'imagePath': 'assets/findpage/288.png'},
            {'title': '碳酸饮料', 'imagePath': 'assets/findpage/289.png'},
            {'title': '豆奶豆浆', 'imagePath': 'assets/findpage/290.png'},
            {'title': '麦片', 'imagePath': 'assets/findpage/291.png'},
            {'title': '健身冲剂', 'imagePath': 'assets/findpage/292.png'},
            {'title': '其他饮料冲剂', 'imagePath': 'assets/findpage/293.png'},
          ]
        },
        {
          'sub_title': '茶',
          'items': [
            {'title': '普洱茶', 'imagePath': 'assets/findpage/294.png'},
            {'title': '花茶', 'imagePath': 'assets/findpage/295.png'},
            {'title': '乌龙茶', 'imagePath': 'assets/findpage/296.png'},
            {'title': '红茶', 'imagePath': 'assets/findpage/297.png'},
            {'title': '绿茶', 'imagePath': 'assets/findpage/298.png'},
            {'title': '白茶', 'imagePath': 'assets/findpage/299.png'},
            {'title': '其他茶', 'imagePath': 'assets/findpage/300.png'},
          ]
        },
        {
          'sub_title': '水果',
          'items': [
            {'title': '水果', 'imagePath': 'assets/findpage/301.png'},
          ]
        },
        {
          'sub_title': '酒',
          'items': [
            {'title': '啤酒', 'imagePath': 'assets/findpage/302.png'},
            {'title': '葡萄酒', 'imagePath': 'assets/findpage/303.png'},
            {'title': '白酒', 'imagePath': 'assets/findpage/304.png'},
            {'title': '果酒', 'imagePath': 'assets/findpage/305.png'},
            {'title': '洋酒', 'imagePath': 'assets/findpage/306.png'},
            {'title': '鸡尾酒', 'imagePath': 'assets/findpage/307.png'},
            {'title': '其他酒', 'imagePath': 'assets/findpage/308.png'},
          ]
        },
      ]
    },
    {
      'title': '学习资料',
      "icon": Icons.import_contacts,
      'sub_titles': [
        {
          'sub_title': '图书期刊',
          'items': [
            {'title': '绘本', 'imagePath': 'assets/findpage/309.png'},
            {'title': '小说', 'imagePath': 'assets/findpage/310.png'},
            {'title': '漫画', 'imagePath': 'assets/findpage/311.png'},
            {'title': '报纸', 'imagePath': 'assets/findpage/312.png'},
            {'title': '课外读物', 'imagePath': 'assets/findpage/313.png'},
            {'title': '其他图书期刊', 'imagePath': 'assets/findpage/314.png'},
          ]
        },
        {
          'sub_title': '专业书',
          'items': [
            {'title': '宇航学院', 'imagePath': 'assets/findpage/315.png'},
            {'title': '机电学院', 'imagePath': 'assets/findpage/316.png'},
            {'title': '机械与车辆学院', 'imagePath': 'assets/findpage/317.png'},
            {'title': '北理鲍曼学院', 'imagePath': 'assets/findpage/318.png'},
            {'title': '光电学院', 'imagePath': 'assets/findpage/319.png'},
            {'title': '信息与电子学院', 'imagePath': 'assets/findpage/320.png'},
            {'title': '集成电路与电子学院', 'imagePath': 'assets/findpage/321.png'},
            {'title': '自动化学院', 'imagePath': 'assets/findpage/322.png'},
            {'title': '网络空间安全学院', 'imagePath': 'assets/findpage/323.png'},
            {'title': '材料学院', 'imagePath': 'assets/findpage/324.png'},
            {'title': '化学与化工学院', 'imagePath': 'assets/findpage/325.png'},
            {'title': '生命学院', 'imagePath': 'assets/findpage/326.png'},
            {'title': '医学技术学院', 'imagePath': 'assets/findpage/327.png'},
            {'title': '数学与统计学院', 'imagePath': 'assets/findpage/328.png'},
            {'title': '物理学院', 'imagePath': 'assets/findpage/329.png'},
            {'title': '管理学院', 'imagePath': 'assets/findpage/330.png'},
            {'title': '经济学院', 'imagePath': 'assets/findpage/331.png'},
            {'title': '教育学院', 'imagePath': 'assets/findpage/332.png'},
            {'title': '外国语学院', 'imagePath': 'assets/findpage/333.png'},
            {'title': '设计与艺术学院', 'imagePath': 'assets/findpage/334.png'},
          ]
        },
        {
          'sub_title': '考试',
          'items': [
            {'title': '期末考试', 'imagePath': 'assets/findpage/335.png'},
            {'title': '教师资格证', 'imagePath': 'assets/findpage/336.png'},
            {'title': '公务员考试', 'imagePath': 'assets/findpage/337.png'},
            {'title': '英语四六级', 'imagePath': 'assets/findpage/338.png'},
            {'title': '托福/雅思', 'imagePath': 'assets/findpage/339.png'},
            {'title': '其他考试', 'imagePath': 'assets/findpage/340.png'},
          ]
        }
      ]
    }
  ];

  void _navigateToPage(dynamic page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => _getPage(page)),
    );
  }

  Widget _getPage(String subtitle) {
    return ItemListPage(searchTitle: subtitle);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text(
            "商品分类",
            style: GoogleFonts.longCang().copyWith(
                fontWeight: FontWeight.bold, fontSize: 30, color: Colors.white),
          ),
          backgroundColor: Colors.orange[400]),
      body: Row(
        children: [
          Expanded(
            flex: 1,
            child: SideBarAnimated(
              sidebarItems: data
                  .map((item) => SideBarItem(
                        iconSelected: item["icon"],
                        text: item['title'],
                      ))
                  .toList(),
              onTap: (index) {
                setState(() {
                  _expandedIndex = _expandedIndex == index ? null : index;
                });
              },
              expandedIndex: _expandedIndex ?? 0,
            ),
          ),
          Expanded(
            flex: 4,
            child: RightPanel(
              data: _expandedIndex != null
                  ? data[_expandedIndex!]['sub_titles']
                  : data[0]['sub_titles'],
              onTap: (subTitle) => _navigateToPage(subTitle),
            ),
          ),
        ],
      ),
    );
  }
}

class RightPanel extends StatelessWidget {
  final List<dynamic>? data;
  final Function(String) onTap; // 添加这个参数

  RightPanel({this.data, required this.onTap}); // 更新构造函数

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: data != null
              ? data!
                  .map<Widget>((subTitle) => GestureDetector(
                        onTap: () => onTap(subTitle['sub_title']),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              subTitle['sub_title'],
                              style: GoogleFonts.zcoolXiaoWei().copyWith(
                                  fontSize: 24, fontWeight: FontWeight.bold),
                            ),
                            SizedBox(
                              height: 20,
                            ),
                            Wrap(
                              spacing: 10,
                              children: (subTitle['items'] as List)
                                  .map<Widget>((item) => ItemWidget(item: item))
                                  .toList(),
                            ),
                            SizedBox(height: 20),
                          ],
                        ),
                      ))
                  .toList()
              : [Text('请选择一个类别')],
        ),
      ),
    );
  }
}

class ItemWidget extends StatelessWidget {
  final Map<String, dynamic> item;

  ItemWidget({required this.item});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(30.0),
          child: Image.asset(
            item['imagePath'],
            width: 60, // Diameter of the circle
            height: 60, // Diameter of the circle
            fit: BoxFit.fitHeight, // Control how the image fits into the circle
          ),
        ),
        SizedBox(height: 5),
        Text(item['title']),
        SizedBox(height: 5)
      ],
    );
  }
}

class SideBarAnimated extends StatefulWidget {
  final List<SideBarItem> sidebarItems;
  final ValueChanged<int>? onTap;
  final int? expandedIndex;

  SideBarAnimated({
    super.key,
    required this.sidebarItems,
    this.onTap,
    this.expandedIndex,
  });

  @override
  State<SideBarAnimated> createState() => _SideBarAnimatedState();
}

class _SideBarAnimatedState extends State<SideBarAnimated>
    with SingleTickerProviderStateMixin {
  late double _height;
  late double _width;

  @override
  Widget build(BuildContext context) {
    _height = MediaQuery.of(context).size.height;
    _width = MediaQuery.of(context).size.width;

    return Container(
      color: Colors.orange[400],
      child: ListView.builder(
        itemCount: widget.sidebarItems.length,
        itemBuilder: (context, index) {
          final item = widget.sidebarItems[index];
          final isExpanded = widget.expandedIndex == index;

          return Container(
            color: isExpanded
                ? Color.fromARGB(255, 253, 247, 255)
                : Colors.orange[400],
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10.0), // 设置圆角半径
              child: ListTile(
                leading: Icon(
                  item.iconSelected,
                  color: isExpanded ? Colors.deepOrange : Colors.white,
                  size: 25.0, // Adjust the size as needed
                ),
                title: Text(
                  item.text,
                  style: isExpanded
                      ? GoogleFonts.zcoolQingKeHuangYou().copyWith(
                          color: Colors.deepOrange,
                          fontWeight: FontWeight.w800,
                          fontSize: 20)
                      : GoogleFonts.zcoolQingKeHuangYou()
                          .copyWith(color: Colors.white),
                ),
                onTap: () {
                  widget.onTap?.call(index);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

class SideBarItem {
  final IconData iconSelected;
  final String text;

  SideBarItem({
    required this.iconSelected,
    required this.text,
  });
}
