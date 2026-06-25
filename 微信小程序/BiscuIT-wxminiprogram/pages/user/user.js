var util = require('../../utils/util.js');
var api = require('../../config/api.js');
Page({
  data: {
    userInfo:{
      userAvatar: '', 
      userName: '',  
      signature: '', 
      userProfile: '', 
      userLevel: '', 
    },
    follows: 10,
    goods : []
  },

  preview: function(event) {
    let url = event.currentTarget.dataset.url
    url = url.slice(0, -3) + 0 //浏览头像大图,分辨率

    wx.previewImage({
      urls: [url] 
    })
    console.log(url)
  },

  onLoad: function(options) {
    let userid = options.sellerId
    util.request(api.GetUserInfo, {id: userid}).then(function(res){
      if(res.success){
        this.setData({
          userInfo: res.data
        })
      }
    })
    util.request(api.PostedList, {id: userid}).then(function(res){
      if(res.success){
        this.setData({
          goods: res.data.list
        })
      }
    })
  },

  onReachBottom: function() {
    console.log("拉到底")
    this.setData({
      page: this.data.page + 1
    })
    
  }
})