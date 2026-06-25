const ApiRootUrl = 'http://47.94.239.171:8080/';

module.exports = {
  //首页
  IndexUrl: ApiRootUrl + 'business/product/recommend', //推荐商品数据接口

  //浏览商品详情
  GoodsDetail: ApiRootUrl + 'business/product/detail', //获得商品的详情

  //搜索
  SearchGoods: ApiRootUrl + 'business/product/search', //搜索页面数据

  //商品发布
  GoodsPost: ApiRootUrl + 'business/product/add', //发布商品
  GoodsModify: ApiRootUrl + 'business/product/modify', //删除自己发布的商品
  AddImg: ApiRootUrl + 'business/product/add-picture', //新增图片

  //用户相关
  CollectList: ApiRootUrl + 'goodsUser/collect', //收藏列表
  CollectAdd: ApiRootUrl + 'business/star/star', //添加收藏
  CollectDelete: ApiRootUrl + 'business/star/cancel-star', //取消收藏
  FollowCount: ApiRootUrl + 'business/follow/count-follower', //粉丝数量
  GetFollowList: ApiRootUrl + 'business/follow/followees', //获取关注列表
  Follow: ApiRootUrl + 'business/follow/follow', //关注
  Unfollow: ApiRootUrl + 'business/follow/cancel-follow', //取消关注
  PostedList: ApiRootUrl + 'business/product/my-product', //发布的商品
  GoodsWant: ApiRootUrl + 'business/conversation/save', //想要
  UploadAvatar: ApiRootUrl + 'user/user/upload-avatar', //修改头像
  EditUserfile: ApiRootUrl + 'user/user/modify', //修改个人资料
  GetUserInfo: ApiRootUrl + 'user/user/profile', //查询用户资料

  //登录
  AuthLoginByWeixin: ApiRootUrl + 'user/user/login-wx', //微信登录

  //消息
  ChatIndex: ApiRootUrl + 'business/conversation/query-list', //消息一览
  ChatForm: ApiRootUrl + 'business/message/query-list', //消息框
  ChatRead: ApiRootUrl + 'business/message/read', //把所有未读设为已读
  ConfirmOrder: ApiRootUrl + 'business/product/finish-order', //确认订单
  SendMsg: ApiRootUrl + '/business/message/save', //发送消息
};