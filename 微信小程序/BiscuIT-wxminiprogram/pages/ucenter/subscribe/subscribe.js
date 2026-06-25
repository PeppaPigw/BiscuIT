const util = require('../../../utils/util.js');
const api = require('../../../config/api.js');

Page({
  data: {
    users: [],
    page: 1,
    size: 10
  },

  onLoad() {
    this.getFollowList();
  },

  getFollowList() {
    let that = this;
    util.request(api.GetFollowList, {
      pageNum: this.data.page,
      pageSize: this.data.size
    }).then(function(res) {
      const users = res.data.list.map(user => ({
        ...user,
        isFollowed: true 
      }));
      that.setData({
        users: users
      });
    });
  },

  onReachBottom() {
    this.setData({
      page: this.data.page + 1
    });
    this.getFollowList();
  },

  // 下拉刷新
  onPullDownRefresh() {
    this.setData({
      page: 1
    });
    this.getFollowList();
  },

  // 切换关注状态
  toggleFollow(e) {
    const userId = e.currentTarget.dataset.id;
    const index = this.data.users.findIndex(user => user.id === userId);
    const updatedUsers = [...this.data.users];
    updatedUsers[index].isFollowed = !updatedUsers[index].isFollowed;

    this.setData({
      users: updatedUsers
    });
    if (updatedUsers[index].isFollowed) {
      this.followUser(userId);
    } else {
      this.unfollowUser(userId);
    }
  },

  // 关注用户
  followUser(userId) {
    util.request(api.Follow, { userId: userId }, 'POST').then(res => {
      wx.showToast({
        title: '已关注',
        icon: 'success'
      });
    }).catch(err => {
      wx.showToast({
        title: '关注失败',
        icon: 'none'
      });
    });
  },

  // 取消关注用户
  unfollowUser(userId) {
    util.request(api.Unfollow, { userId: userId }, 'POST').then(res => {
      wx.showToast({
        title: '已取消关注',
        icon: 'success'
      });
    }).catch(err => {
      wx.showToast({
        title: '取消关注失败',
        icon: 'none'
      });
    });
  }
});
