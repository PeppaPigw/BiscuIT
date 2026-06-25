# BiscuIT 🍪

> 校园二手商品交易平台 — Campus Second-hand Trading Platform

BiscuIT 是一款基于 Flutter 构建的校园二手商品交易 App，支持商品推荐、分类浏览、发布闲置、即时聊天等功能。本项目为北京理工大学 JXL 课程项目。

BiscuIT is a Flutter-based campus second-hand trading app featuring product recommendations, category browsing, item listing, and real-time chat. Built as a course project for Beijing Institute of Technology.

## Features ✨

| | Feature | Description |
|---|---------|-------------|
| 🏠 | **卡片推荐** | Tinder 风格的卡片滑动推荐，左右滑动表达偏好 |
| 🔍 | **分类浏览** | 7 大品类、数百种细分商品分类 |
| 📦 | **发布闲置** | 支持图片上传、三级分类选择、AI 辅助描述生成 |
| 💬 | **即时聊天** | 基于轮询的即时消息系统，支持文字和图片 |
| ❤️ | **收藏 / 关注** | 收藏商品、关注卖家 |
| 👤 | **个人主页** | 头像编辑、个性签名、等级系统、商品管理 |

## Screenshots 📱

| 登录页 | 首页推荐 | 商品分类 | 发布闲置 |
|--------|----------|----------|----------|
| 渐变风格登录/注册 | Tinder 风格卡片 | 侧边栏分类导航 | AI 辅助描述 |

## Tech Stack 🛠️

- **Framework**: Flutter (SDK ^3.5.3)
- **State Management**: BLoC (flutter_bloc ^9.0.0)
- **Networking**: http ^1.2.2
- **UI Components**:
  - `flutter_card_swiper` — 卡片滑动推荐
  - `salomon_bottom_bar` — 底部导航栏
  - `flutter_chat_ui` / `flutter_chat_types` — 聊天界面
  - `flutter_staggered_grid_view` — 瀑布流布局
  - `google_fonts` — 自定义字体
  - `flutter_screenutil` — 屏幕适配
- **Other**: `image_picker` (图片选择), `video_player` (启动视频)

## Project Structure 📁

```
lib/
├── main.dart                     # 应用入口
├── main_page.dart                # 主页面（底部导航 + 启动视频）
├── user_information.dart         # 全局用户信息单例
├── pages/
│   ├── login_signup/             # 登录 / 注册
│   │   ├── login_page.dart       # 登录页容器
│   │   ├── sign_in.dart          # 登录表单
│   │   ├── sign_up.dart          # 注册表单
│   │   └── bubble_indicator_painter.dart  # 动画指示器
│   ├── home/
│   │   ├── home_page.dart        # 首页（卡片推荐）
│   │   ├── home_page_card.dart   # 商品卡片组件
│   │   ├── home_page_candidate.dart # 数据模型 + API
│   │   └── search_field.dart     # 搜索栏
│   ├── find/
│   │   └── find_page.dart        # 分类浏览页
│   ├── sell/
│   │   └── sell_page.dart        # 发布闲置页
│   ├── chat/
│   │   ├── channel_list_page.dart # 会话列表
│   │   └── chat_page.dart        # 聊天详情页
│   ├── profile/
│   │   ├── profile_page.dart     # 个人主页
│   │   ├── contact_us.dart       # 联系开发者
│   │   ├── my_followings.dart    # 我的关注
│   │   ├── my_level.dart         # 等级页
│   │   ├── myfavourite/          # 我的收藏
│   │   └── mylist/               # 我的商品
│   ├── ItemDetail/
│   │   └── item_detail_page.dart # 商品详情页
│   └── Itemlist/
│       ├── item_list_page.dart   # 商品列表（搜索结果）
│       ├── item_list_card.dart   # 列表卡片
│       ├── list_candidate.dart   # 数据模型
│       └── my_list_candidates.dart # 数据模型
└── assets/
    ├── profile/                  # 用户头像
    ├── icon/                     # 应用图标
    ├── findpage/                 # 分类图标 (300+)
    └── video/                    # 启动动画视频
```

## Getting Started 🚀

### Prerequisites

- Flutter SDK ^3.5.3
- Dart SDK ^3.5.3

### Run

```bash
flutter pub get
flutter run
```

### Build

```bash
flutter build apk    # Android
flutter build ios    # iOS
```

## Backend API 🌐

本项目使用自定义后端 API（`https://47.94.239.171:8080`），主要端点：

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/user/user/login` | POST | 用户登录 |
| `/user/user/register` | POST | 用户注册 |
| `/business/recommend` | GET | 获取推荐商品 |
| `/business/product/add` | POST | 发布商品 |
| `/business/product/detail/{id}` | GET | 商品详情 |
| `/business/product/search` | GET | 搜索商品 |
| `/business/star/star/{id}` | POST | 收藏商品 |
| `/business/follow/follow/{id}` | POST | 关注卖家 |
| `/business/message/save` | POST | 发送消息 |
| `/business/conversation/query-list` | POST | 会话列表 |

## License 📄

Private — course project.