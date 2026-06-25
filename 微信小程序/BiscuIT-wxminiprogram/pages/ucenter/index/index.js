var util = require('../../../utils/util.js');
var api = require('../../../config/api.js');

Page({
  data: {
    userInfo:{
      userAvatar: '', 
      userName: '',  
      signature: '', 
      userProfile: '', 
      userLevel: '', 
    },
    follows: 0
  },

  onLoad: function(){
    let userinfo = wx.getStorageSync('userInfo')
    this.setData({
      userInfo: userinfo
    })
    util.request(api.FollowCount, {}, 'GET').then(function(res){
      if(res.success){
        this.setData({
          follows: res.data.countFollower
        })
      }
    })
  },
  
  changeAvatar: function() {
    wx.chooseMedia()({
      mediaType: 'image',
      count: 1,
      success: (res) => {
        let filePath = res.tempfiles[0].tempFilePath
        this.setData({
          'userInfo.userAvatar': filePath
        });
        wx.uploadFile({
          url: UploadAvatar,
          filePath: filePath, 
          name: 'file',  
          header: { 
            'Content-Type': 'multipart/form-data',
            'token': wx.getStorageSync('userInfo').token
          },
          success(res) {
            console.log(res.data);
          }
        });
      }
    })
  },

  // 编辑昵称
  editName: function() {
    wx.showModal({
      title: '修改昵称',
      content: this.data.userInfo.userName,
      editable: true,
      success: (res) => {
        if (res.confirm) {
          this.setData({
            'userInfo.userName': res.content
          });
          util.request(api.EditUserfile, {userName: res.content}, 'POST').then(function(res) {
            if(!res.success){
              util.showErrorToast("修改失败")
            }
          })
        }
      }
    });
  },

  // 编辑签名
  editSignature: function() {
    wx.showModal({
      title: '修改签名',
      content: this.data.userInfo.signature,
      editable: true,
      success: (res) => {
        if (res.confirm) {
          this.setData({
            'userInfo.signature': res.content
          });
          util.request(api.EditUserfile, {userSignature: res.content}, 'POST').then(function(res) {
            if(!res.success){
              util.showErrorToast("修改失败")
            }
          })
        }
      }
    });
  },

  // 编辑个人简介
  editProfile: function() {
    wx.showModal({
      title: '修改简介',
      content: this.data.userInfo.userProfile,
      editable: true,
      success: (res) => {
        if (res.confirm) {
          this.setData({
            'userInfo.userProfile': res.content
          });
          util.request(api.EditUserfile, {userProfile: res.content}, 'POST').then(function(res) {
            if(!res.success){
              util.showErrorToast("修改失败")
            }
          })
        }
      }
    });
  }
});
