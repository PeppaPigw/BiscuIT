var util = require('../../../utils/util.js');
var api = require('../../../config/api.js');


Page({
  data: {
    postList: [],
    page: 1,
    size: 10
  },

  getPostList() {
    let that = this;
    util.request(api.PostedList, {
      page: this.data.page,
      size: this.data.size
    }).then(function (res) {
      if (res.errno === 0) {
        console.log(res.data);
        that.setData({
          postList: that.data.collectList.concat(res.data),
        });
      }
    });
  },
  onLoad: function () {
    this.getPostList();
  },


  onReachBottom: function () {
    console.log("拉到底")
    this.setData({
      page: this.data.page + 1
    })
    this.getCollectList()
  },

  navigate(e) {
    let id = e.currentTarget.dataset.id
    wx.navigateTo({
      url: "/pages/post/post/post?id=" + id
    })
  }
})