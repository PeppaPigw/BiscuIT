const util = require('../../utils/util.js');
const api = require('../../config/api.js');

Page({
  data: {
    indexGoods : [],
    page: 1,
    size: 10,
  },

  getIndexData: function() {
    let that = this;
    util.request(api.IndexUrl,{
      userId: wx.getStorageSync('userInfo').id,
      pageNum: this.data.page,
      pageSize: this.data.size
    }).then(function(res) {
      console.log(res.data)
      that.setData({
        indexGoods: that.data.indexGoods.concat(res.data.list)
      });
    });
  },

  dislike: function (e) {
    const itemId = e.currentTarget.dataset.id; 
    const updatedGoods = this.data.indexGoods.filter(item => item.id !== itemId);
    this.setData({
      indexGoods: updatedGoods
    });
  },

  onshow: function() {
    this.getIndexData();
  },

  onPullDownRefresh: function() {
    console.log("上拉刷新")
    this.onLoad()
    setTimeout(function callback() {
      wx.stopPullDownRefresh()
    }, 500)


  },
  onReachBottom: function() {
    console.log("拉到底")
    this.setData({
      page: this.data.page + 1
    })
    this.getIndexData()
  },
})