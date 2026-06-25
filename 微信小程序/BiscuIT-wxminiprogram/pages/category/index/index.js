const { category } = require('../../../config/category.js'); 

Page({
  data: {
    categories: category, 
    selectedFirstLevel: null, // 当前选中的一级分类索引
    selectedSecondLevel: null, // 当前选中的二级分类索引
    isPosting: false
  },

  onLoad(options) {
    if(options.isPosting){
      this.setData({
        isPosting: options.isPosting
      })
    }
  },

  // 选择一级分类
  onSelectFirstLevel(e) {
    this.setData({
      selectedFirstLevel: e.currentTarget.dataset.index,
      selectedSecondLevel: 0, // 重置二级分类选择
    });
  },

  // 选择二级分类
  onSelectSecondLevel(e) {
    this.setData({
      selectedSecondLevel: e.currentTarget.dataset.index,
    });
  },

  onSelectThirdLevel(e) {
    const title = e.currentTarget.dataset.title;
    if(this.data.isPosting){
      const pages = getCurrentPages(); 
      const prevPage = pages[pages.length - 2];
      prevPage.setData({
        "postInfo.categoryName": title
      })
      wx.navigateBack({
        delta: 1 
      })
    }
    else {
      wx.navigateTo({
        url: `../../search/search?title=${title}`, 
      });
    }
  },
});