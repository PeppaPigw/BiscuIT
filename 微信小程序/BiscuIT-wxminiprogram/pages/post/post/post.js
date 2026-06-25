var util = require('../../../utils/util.js');
var api = require('../../../config/api.js');
var category = require('../../../config/category.js')
Page({
  data: {
    postInfo: {
      id: 0,
      sellerId: 0,
      categoryName: '',
      title: '',
      detail: '',
      pictures: [],
      fineness: -1,
      brand: '',
      model: '',
      price: 0.0,
      location: -1,
      status: 0,
      createTime: '',
      updateTime: ''
    },
    imgList: [],
    isModifying: false,
    locations: category.locations,
    defaultFineness: -1,
    defaultLocation: -1
  },

  onLoad: function(options) {
    if(options.id){
      let that = this;
      util.request(api.GoodsDetail + '/' + this.data.id).then(function(res) {
        if (res.success) {
          console.log(res.data)
          that.setData({
            postInfo: res.data
          })
          that.setData({
            isModifying: true,
            defaultFineness: that.data.postInfo.fineness,
            defaultLocation: that.data.postInfo.location,
            imgList: this.data.postInfo.pictures
          })
        }
      });
    }
    else {
      let myid = wx.getStorageSync('userInfo').id
      this.setData({
        "postInfo.sellerId": myid
      })
    }
  },

  addImage() {
    let that = this;
    let remain = 10 - this.data.imgList.length;
    let tmpList = this.data.imgList;
    console.log('上传图片')
    wx.chooseMedia({
      mediaType: 'image',
      count: remain,
      success(res) {
        console.log(res)
        const tempFiles = res.tempFiles;
        let length = tempFiles.length
        for (var i = 0; i < length; i++) {
          tmpList = tmpList.concat(tempFiles[i].tempFilePath) 
        }
        that.setData({
          imgList: tmpList
        })
        console.log(that.data.imgList)
      },
      fail(res) {
        console.log(res);
      },
    })
  },

  compressImg(url, i) {
    let that = this
    wx.compressImage({
      src: url, // 图片路径
      quality: 50, // 压缩质量
      success() {
        console.log("压缩后重新上传")
        that.data.imgList[i] = url
      },
      fail(res) {
        console.log(res)
        console.log("压缩失败 ")
      }
    })
  },
  removeImg(event){
    console.log("删除元素")
    let index = event.currentTarget.dataset.index
    let that = this
    that.data.imgList.splice(index, 1)
    this.setData({
      imgList: that.data.imgList ,
    })

  },

  onPost() {
    let data = this.data.postInfo
    delete data.pictures
    if(!this.data.isModifying) {
      delete data.id
      let currentDate = new Date()
      data.createTime = util.formatDate(currentDate)
      util.request(api.GoodsPost, data, 'POST').then(function(res) {
        if (res.success) {
          uploadImg(res.data.id)
        }
      });
    }
    else {
      let currentDate = new Date()
      data.updateTime = currentDate
      util.request(api.GoodsModify, data, 'POST').then(function(res) {
        if (res.success) {
          uploadImg(data.id)
        }
      });
    }

  },

  uploadImg(id) {
    for (var index in that.data.imgList) {
      wx.uploadFile({
        url: api.AddImage + '/' + id,
        filePath: that.data.imgList[index], 
        name: 'file',  
        header: { 'Content-Type': 'multipart/form-data' },
        success(res) {
          console.log(res.data);
        }
      });
    }
    setTimeout(function goback() {
      wx.reLaunch({
        url: '/pages/index/index'
      })
    }, 1000)

    wx.showToast({
      title: '发布成功'
    })
  },

  bindInputDesc(event) {
    this.setData({
      "postInfo.detail": event.detail.value,
    })
    console.log(event.detail)
  },

  bindInputTitle(event) {
    this.setData({
      "postInfo.title": event.detail.value,
    })
    console.log(event.detail)
  },

  bindInputPrice(event) {
    this.setData({
      "postInfo.price": event.detail.value,
    })
    console.log(event.detail)

  },
  
  changeLocation(event) {
    this.setData({
      "postInfo.location": event.detail.value
    })
  },

  changeFineness(event) {
    this.setData({
      "postInfo.fineness": event.detail.value
    })
  },

  bindInputBrand(event){
    this.setData({
      "postInfo.brand": event.detail.value
    })
  },

  bindInputModel(event){
    this.setData({
      "postInfo.model": event.detail.value
    })
  }
})