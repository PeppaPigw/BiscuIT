var api = require('../config/api.js');

function formatDate(date) {
  const year = date.getFullYear();  // 获取年份
  const month = (date.getMonth() + 1).toString().padStart(2, '0');  // 获取月份，月份从0开始，需要加1，并且确保是2位数
  const day = date.getDate().toString().padStart(2, '0');  // 获取日期，并确保是2位数
  const hours = date.getHours().toString().padStart(2, '0');  // 获取小时，并确保是2位数
  const minutes = date.getMinutes().toString().padStart(2, '0');  // 获取分钟，并确保是2位数
  const seconds = date.getSeconds().toString().padStart(2, '0');  // 获取秒数，并确保是2位数

  // 返回格式化后的时间字符串
  return `${year}-${month}-${day} ${hours}:${minutes}:${seconds}`;
}

/**
 * request
 */
function request(url, data = {}, method = "GET") {
  return new Promise(function(resolve, reject) {
    // 检查 token 是否存在
    const token = wx.getStorageSync('userInfo') ? wx.getStorageSync('userInfo').token : null;
    
    if (token != null) {
      wx.request({
        url: url,
        data: data,
        method: method,
        header: {
          'Content-Type': 'application/json',
          'token': token
        },
        success: function(res) {
          console.log("success");
          if (res.statusCode == 200) {
            resolve(res.data);
          } else {
            reject(res.errMsg);
          }
        },
        fail: function(err) {
          reject(err);
          console.log("failed");
        }
      });
    } else {
      reject("Token is missing");
    }
  });
}


/**
 * 在后端服务器进行登录
 */
function backendLogin(detail) {
  console.log("在后端服务器进行登录")
  let that = this;
  let userAccount = detail.userInfo.nickName;
  return new Promise(function(resolve, reject) {
    //登录远程服务器
    wx.request({
      url: api.AuthLoginByWeixin,
      data: {
        userAccount : userAccount,
        userPassword : "111",
      },
      method: 'POST',
      header: {
        'Content-Type': 'application/json',
        'token': null
      },
      success: function(res) {
        console.log("success");
        if (res.statusCode == 200) {
          let info = res.data.data
          info.userAvatar = detail.userInfo.avatarUrl
          wx.setStorageSync('userInfo', info);
          resolve(res.data.data);
        } else {
          reject(res.errMsg);
        }
      },
      fail: function(err) {
        reject(err)
        console.log("failed")
      }
    })
  });
}

/**
 * 获取userInfo,只有已经授权的用户能使用这个接口
 */
function getUserInfo() {
  const app = getApp();
  return new Promise(function(resolve, reject) {
    wx.getUserInfo({
      withCredentials: true,
      success: function(res) {
        console.log(res)
        resolve(res);
      },
      fail: function(err) {
        reject(err);
      }
    })
  });
}

function showErrorToast(msg) {
  wx.showToast({
    title: msg,
    image: '/static/images/icon_error.png'
  })
}

module.exports = {
  formatDate,
  request,
  showErrorToast,
  getUserInfo,
  backendLogin
}