var util = require('../../../utils/util.js');
var api = require('../../../config/api.js');

Page({
  data: {
    id: 0,
    chatterName: '',
    chatterId: '',
    chatterAvatar: '',
    productId: 0,
    productPicture: '',
    myid: '',
    myName: '',
    myAvatar: 'https://i.postimg.cc/RVbDV5fN/anonymous.png',
    isSeller: false,
    isConfirmed: false,
    historyList: [],
    input: '',
    typing: '',
  },

  
  onLoad: function(options) {
    let myInfo = wx.getStorageSync('userInfo')
    this.setData({
      id: options.id,
      chatterName: options.chatterName,
      chatterAvatar: options.chatterAvatar,
      productPicture: options.img,
      myid: myInfo.id,
      myName: myInfo.userName,
      myAvatar: myInfo.userAvatar,
      isSeller: myInfo.id === options.sellerId
    })
    this.startTimer()
  },

  onHide: function() {
    this.stopTimer()
  },

  getHistory: function() {
    let that = this;
    util.request(api.ChatForm, { conversationId: this.data.id }).then(function(res) {
      if (res.success) {
        console.log(res.data);
        that.setData({
          historyList: res.data.list
        });
      } else {
        console.log(res);
      }
    });
  },
  
  
  startTimer() {
    this.timer = setInterval(() => {
      this.getHistory()
    }, 3000);  
  },

  stopTimer() {
    if (this.timer) {
      clearInterval(this.timer);
      this.timer = null;
    }
  },

  toGoods: function(event) {
    let goodsId = event.target.dataset.id;
    wx.navigateTo({
      url: '/pages/goods/goods?id=' + goodsId,
    });
  },

  inputChange: function(e) {
    console.log(e.detail.value)
    this.setData({
      input: e.detail.value
    })
  },

  sendMsg: function() {

    let that = this
    var input = this.data.input
    this.setData({
      typing: '',
      input: '',
    })
    if (input.trim() == '') {
      return
    }
    util.request(api.sendMsg, { 
      toId: this.data.chatterId,
      content: input
    }, 'POST').then(function(res) {
      if(!res.success){
        console.log(res)
      }
    })
  },

  confirmOrder() {
    let that = this
    let pid = this.data.productId
    let sid = this.data.isSeller ? this.data.myid : this.data.chatterId
    let bid = this.data.isSeller ? this.data.chatterId : this.data.myid
    util.request(api.ConfirmOrder, { 
      productId: pid,
      sellerId: sid,
      buyerId: bid
    }, 'POST').then(function() {
      that.setData({
        isConfirmed: true
      })
    })
  },

  buy() {
    util.request(api.sendMsg, { 
      toId: this.data.chatterId,
      type: 2
    }, 'POST').then(function(res) {
      if(!res.success){
        console.log(res)
      }
    })
  }
})