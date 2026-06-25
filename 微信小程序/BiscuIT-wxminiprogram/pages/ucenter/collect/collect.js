var util = require('../../../utils/util.js');
var api = require('../../../config/api.js');


Page({
  data: {
    collectList: [],
    page: 1,
    size: 10
  },

  getCollectList() {
    let that = this;
    util.request(api.CollectList, {
      page: this.data.page,
      size: this.data.size
    }).then(function (res) {
      if (res.errno === 0) {
        console.log(res.data);
        that.setData({
          collectList: that.data.collectList.concat(res.data),
        });
      }
    });
  },
  onLoad: function () {
    this.getCollectList();
  },


  onReachBottom: function () {
    console.log("拉到底")
    this.setData({
      page: this.data.page + 1
    })
    this.getCollectList()
  },
})