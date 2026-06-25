var app = getApp();
var util = require('../../utils/util.js');
var api = require('../../config/api.js');

Page({
  data: {
    id: 0,
    goods: {},
    isSeller: false,
    openDelete: false,
    noCollectImage: "/static/images/detail_star.png",
    hasCollectImage: "/static/images/detail_star_checked.png",
    collectBackImage: "/static/images/detail_star.png"
  },
  getGoodsInfo: function() {
    let that = this;
    util.request(api.GoodsDetail + '/' + this.data.id).then(function(res) {
      if (res.success) {
        console.log(res.data)

        that.setData({
          goods: res.data
        });

        if (that.data.goods.userHasCollect == 1) {
          that.setData({
            'collectBackImage': that.data.hasCollectImage
          });
        } else {
          that.setData({
            'collectBackImage': that.data.noCollectImage
          });
        }

        if (that.data.goods.sellerId == wx.getStorageSync('userInfo').id) {
          console.log("当前用户是卖家")
          that.setData({
            isSeller: true
          });
        }
      }
    });

  },

  deleteGoods: function() {
    let that = this;
    util.request(api.GoodsDelete + '/' + that.data.id, {}, 'DELETE').then(function(res) {
      if (res.errno === 0) {

        setTimeout(function goback() {
          wx.reLaunch({
            url: '/pages/index/index'
          })
        }, 1000)

        wx.showToast({
          title: '删除成功'
        })
      } else {
        console.log(res.errmsg)
      }
    });

  },

  onLoad: function(options) {
    this.setData({
      id: parseInt(options.id),
    });
    this.getGoodsInfo();
  },


  switchDeletetPop: function() {
    let that = this
    if (that.data.openDelete == false) {
      that.setData({
        openDelete: true
      });
    }

  },

  closeDelete: function() {
    this.setData({
      openDelete: false,
    });
  },

  addCannelCollect: function() {
    let that = this;
    util.request((that.data.goods.userHasCollect ? api.CollectDelete : api.CollectAdd) + '/' + this.data.id + '/', {}, "POST").then(function(res) {
      if (res.success) {
        that.setData({
          userHasCollect: !that.data.userHasCollect
        });

        if (that.data.userHasCollect) {
          that.setData({
            'collectBackImage': that.data.hasCollectImage
          });
        } else {
          that.setData({
            'collectBackImage': that.data.noCollectImage
          });
        }

      } else {
        wx.showToast({
          image: '/static/images/icon_error.png',
          title: _res.errmsg,
          mask: true
        });
      }
    });
  },

  preview: function(event) {
    let url = event.currentTarget.dataset.url
    let urls = []
    for (var i in this.data.goods.picture) {
      urls.push(this.data.goods.picture[i])
    }

    wx.previewImage({
      current: url,
      urls: urls 
    })
    console.log(url)
  },

  want: function() {
    let data = {
      sellerId: this.data.goods.sellerId,
      id: this.data.id,
      productPicture: this.data.goods.pictures[0]
    }
    util.request(api.GoodsWant, data, "POST").then(function(res) {
      if (res.success) {
        wx.switchTab({
          url: '/pages/chat/chatIndex/chatIndex'
        })
      } else {
        console.log(res)
      }
    })
  },
})