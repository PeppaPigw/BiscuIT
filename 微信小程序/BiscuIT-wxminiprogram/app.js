var user = require('./services/user.js');


App({
  onLaunch: function() {
    user.checkLogin().then(res => {
      console.log('登陆过')
      this.globalData.userInfo = wx.getStorageSync('userInfo');
      wx.navigateTo({
        url: '/pages/index/index',
      })
    }).catch(() => {
      console.log('没登陆过')
    });
  },

  globalData: {
    userInfo: {
      id: 0,
      userAccount: 'Hi,游客',
      userPassword: '',
      userName: '',
      userAvatar: 'https://i.postimg.cc/RVbDV5fN/anonymous.png',
      userProfile: '',
      userSignature: '',
      userExperience: null,
      userLevel: null,
      userRole: null,
      createTime: '',
      updateTime: '',
      token: null
    }
  }
})