<template>

        <div id="registerInputLabel">
            <div id="registerInputLabelImg"></div>
            <div id="registerInputLabelTitle">
                BiscuIT
            </div>
        </div>
        <form @submit.prevent="handleRegister">
        <div id="registerInputForm">
            <div id="registerInputFormUsername">
                <input type="text" id="registerInputFormUsernameGet" placeholder="账号" v-model="userAccount" required>
            </div>
            <div id="registerInputFormPassword">
                <input type="password" id="registerInputFormPasswordGet" placeholder="密码" v-model="userPassword" required>
            </div>
            <div id="registerInputFormConfirm">
                <input type="password" id="registerInputFormConfirmGet" placeholder="确认密码" v-model="confirmPassword" required>
            </div>
            <div id="registerInputFormButton">
                <button type="submit" id="registerInputFormButtonUpdate">注册</button>
                <button @click="goToLogin" id="registerInputFormButtonBack">返回</button>
            </div>
        </div>
        </form>
</template>

<script>
import axios from 'axios';
    export default{
        name:"registerInput",
        data(){
            return{
                userAccount:'',
                userPassword:'',
                confirmPassword:'',
                errorMessage:''
            };
        },
        methods:{
            handleRegister() {
            
              if (!this.userAccount || !this.userPassword || !this.confirmPassword) {
              this.errorMessage = '所有字段都是必填的！';
              return;
            }
            if (this.userPassword !== this.confirmPassword) {
              this.errorMessage = '密码和确认密码不匹配！';
              return;
            }
 
           // 模拟发送注册请求到后端
            axios.post('/user/user/register', {
              userAccount: this.userAccount,
              userPassword: this.userPassword
            })
            .then(response => {
              // 在这里处理成功的响应，例如跳转到首页或显示成功消息
              alert('注册成功！');
              // 假设我们想要跳转到用户个人资料页面（仅为示例）
              // this.$router.push('/user/profile');
            })
            .catch(error => {
              // 在这里处理错误响应
              this.errorMessage = '注册失败，请重试。';
              console.error(error);
            });
          },
          goToLogin() {
            // 跳转到登录界面，这里我们简单地通过更改URL来模拟
            this.$router.push({name:"load"});
          }
        }
    }

</script>

<style scoped>
    #registerInputLabel{
        padding-top: 0px;
        padding-left: 0px;
        height: 100px;
        margin: 0px 0px;
        width: 100%;
        background-color: #fbe74f;
    }
    #registerInputLabelImg{
        width: 100px;
        height: 100px;
        background-image: url(../assets/label.png);
        background-size: contain;
        float: left;
    }
    #registerInputLabelTitle{
        width: 200px;
        height: 100px;
        line-height: 100px;
        font-size: 50px;
        text-align: center;
        float: left;
    }
    #registerInputForm{
        width: 600px;
        height: 800px;
        margin: 50px auto;
    }
    #registerInputFormUsername{
        width: 500px;
        height: 100px;
        float: left;
    }
    #registerInputFormUsernameGet{
        width: 350px;
        height: 50px;
        float: right;
        margin-top: 35px;
        margin-right: 55px;
        border-radius: 25px;
        padding-left: 25px;
        font-size: 20px;
    }
    #registerInputFormPassword{
        width: 500px;
        height: 100px;
        float: left;
    }
    #registerInputFormPasswordGet{
        width: 350px;
        height: 50px;
        float: right;
        margin-top: 35px;
        margin-right: 55px;
        border-radius: 25px;
        padding-left: 25px;
        font-size: 20px;
    }
    #registerInputFormConfirm{
        width: 500px;
        height: 100px;
        float: left;
    }
    #registerInputFormConfirmGet{
        width: 350px;
        height: 50px;
        float: right;
        margin-top: 35px;
        margin-right: 55px;
        border-radius: 25px;
        padding-left: 25px;
        font-size: 20px;
    }
    
    #registerInputFormButton{
        width: 500px;
        height: 100px;
        float: left;
    }
    #registerInputFormButtonUpdate{
        width: 150px;
        height: 50px;
        font-size: 25px;
        float: left;
        margin: 30px 50px;
        border-radius: 25px;
        border-style: none;
        background-color: #fbe74f;
    }
    #registerInputFormButtonBack{
        width: 150px;
        height: 50px;
        font-size: 25px;
        float: left;
        margin: 30px 50px;
        border-radius: 25px;
        border-style: none;
        background-color: #fbe74f;
    }


</style>