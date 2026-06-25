# BiscuIT 🍪

> 课程设计项目 — 校园二手交易平台

BiscuIT 是一个面向高校的校园二手交易平台，采用微服务架构，覆盖移动端、网页端、微信小程序三端。

---

## 项目结构

```
BiscuIT/
├── 后端/                    # Spring Cloud 微服务后端
│   ├── biscuit/
│   │   ├── common/          # 公共模块（工具类、通用配置）
│   │   ├── gateway/         # 网关服务
│   │   ├── generator/       # 代码生成器
│   │   ├── user/            # 用户服务
│   │   └── business/        # 业务服务
│   ├── jar 包/              # 预编译可执行 JAR
│   └── 接口文档/             # API 接口文档（Markdown）
├── 移动端/                   # Flutter 移动应用
│   └── biscuit/
├── 网页端/                   # Vue.js 网页应用
│   └── biscuit/
│       └── vue-demo/        # Vue 前端项目
└── 微信小程序/               # 微信小程序
    └── BiscuIT-wxminiprogram/
```

## 技术栈

| 模块 | 技术 |
|------|------|
| **后端** | Java 17, Spring Boot 3.0, Spring Cloud 2022, Spring Cloud Alibaba, MyBatis 3.0, MySQL |
| **移动端** | Flutter 3.5+, Dart |
| **网页端** | Vue 2, Element Plus, Vue Router, Vuex, Axios |
| **微信小程序** | 原生微信小程序框架 |

## 功能特性

- 🏠 首页商品浏览 & 轮播展示
- 🔍 商品搜索 & 分类筛选
- 📦 商品发布、编辑、管理
- ⭐ 收藏 & 关注
- 💬 即时聊天（站内信）
- 👤 个人中心 & 用户管理

## 快速开始

### 后端

```bash
cd 后端/biscuit
mvn clean package -DskipTests
java -jar user/target/user-0.0.1-SNAPSHOT.jar
java -jar business/target/business-0.0.1-SNAPSHOT.jar
java -jar gateway/target/gateway-0.0.1-SNAPSHOT.jar
```

### 移动端

```bash
cd 移动端/biscuit
flutter pub get
flutter run
```

### 网页端

```bash
cd 网页端/biscuit/vue-demo
npm install
npm run serve
```

### 微信小程序

使用微信开发者工具打开 `微信小程序/BiscuIT-wxminiprogram` 目录。

## 许可证

[MIT](LICENSE)
