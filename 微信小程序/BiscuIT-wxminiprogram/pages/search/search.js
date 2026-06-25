var util = require('../../utils/util.js');
var api = require('../../config/api.js');

Page({
  data: {
    keyword: '',
    productSearchSort: 0,
    searchStatus: true,
    goodsList: [],
    defaultKeyword: '输入关键字',
    page: 1,
    size: 10,
  },

  closeSearch: function() {
    wx.navigateBack()
  },

  clearKeyword: function() {
    this.setData({
      keyword: '',
    });
  },
  onLoad: function(options) {
    if(options.title){
      this.setData({
        keyword: options.title
      })
      this.getGoodsList()
    }
  },

  inputChange: function(e) {
    this.setData({
      keyword: e.detail.value,
    });
  },

  onSelectSort: function (e) {
    const selectedSort = e.currentTarget.dataset.index;
    this.setData({
      productSearchSort: selectedSort
    });
    this.getSearchResult(this.keyword)
  },
 
  getSearchResult(keyword) {
    this.setData({
      keyword: keyword,
      page: 1,
      goodsList: []
    });
    this.getGoodsList();
  },
  onKeywordConfirm(event) {
    this.getSearchResult(event.detail.value);
  },

  onReachBottom: function() {
    console.log("拉到底")
    this.setData({
      page: this.data.page + 1
    })
    this.getGoodsList()
  },

  getGoodsList: function() {
    let that = this;
    util.request(api.SearchGoods,{
      content: this.data.keyword,
      productSearchSort: this.data.productSearchSort,
      location: this.data.location,
      pageNum: this.data.page,
      pageSize: this.data.size
    }).then(function(res) {
      console.log(res.data)
      that.setData({
        goodsList: that.data.indexGoods.concat(res.data.list),
        searchStatus: true
      });
    });
  }
})