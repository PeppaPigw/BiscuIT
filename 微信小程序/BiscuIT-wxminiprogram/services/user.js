/**
 * 用户相关服务
 */

function checkLogin() {
  return new Promise(function(resolve, reject) {
    if (wx.getStorageSync('userInfo').token != null) {
      resolve(true);
    } else {
      reject(false); //没有登陆过
    }
  });
}


module.exports = {
  checkLogin
};