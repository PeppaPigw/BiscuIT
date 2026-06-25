var app = getApp();
var util = require('../../utils/util.js');

Page({

  /**
   * 页面的初始数据
   */
  data: {
    userInfo: app.globalData.userInfo,
    hasUserInfo: false,
    canIUse: wx.canIUse('button.open-type.getUserInfo'),
    load: false
  },

  startLogin: function(e) {
    this.setData({
      "userInfo.userAccount": e.detail.userInfo.nickName,
      "userInfo.userAvatar": e.detail.userInfo.avatarUrl,
      load: true
    })
    util.backendLogin(e.detail).then((userInfo) => {
      this.setData({
        hasUserInfo: true
      })
    });
  },

  goback: function() {
    wx.navigateBack({
      delta: 1
    })
  },
})