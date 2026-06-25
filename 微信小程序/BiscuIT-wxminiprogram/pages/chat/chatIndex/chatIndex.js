var util = require('../../../utils/util.js');
var api = require('../../../config/api.js');

Page({
  data: {
    chatList: []
  },

  onShow: function() {
    this.startTimer()
  },

  onHide: function() {
    this.stopTimer()
  },
 
  getChatList: function() {
    let that = this;
    util.request(api.ChatIndex, {}).then(function(res) {
      if (res.success) {
        console.log(res.data);
        that.setData({
          chatList: res.data.list
        });
      } else {
        console.log(res)
      }
    })
  },

  navForm: function(e) {
    let chatId = e.currentTarget.dataset.id
    let chatterAvatar = e.currentTarget.dataset.chatterAvatar
    let img = e.currentTarget.dataset.img
    let sellerId = e.currentTarget.dataset.sellerId
    let chatterName = e.currentTarget.dataset.chatterName
    wx.navigateTo({
      url: '/pages/chat/chatForm/chatForm?id=' + chatId + '&chatterAvatar=' + chatterAvatar + '&img=' + img + '&sellerId=' + sellerId + '&chatterName=' + chatterName
    })
  },

  startTimer() {
    this.timer = setInterval(() => {
      this.getChatList()
    }, 3000);  
  },

  stopTimer() {
    if (this.timer) {
      clearInterval(this.timer);
      this.timer = null;
    }
  },

  onPullDownRefresh: function() {
    console.log("上拉刷新")
    this.onShow()
    setTimeout(function callback() {
      wx.stopPullDownRefresh()
    }, 500)
  }
})