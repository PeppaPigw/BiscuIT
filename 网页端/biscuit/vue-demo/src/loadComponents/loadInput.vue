<template>
    <div id="loadInput">
        <form @submit.prevent="handleLogin">
        <div id="loadInputUsername">
            <input type="text" id="loadInputUsernameGet" placeholder="账号" v-model="userAccount" required>
        </div>
        <div id="loadInputPassword">
            <input type="password" id="loadInputPasswordGet" placeholder="密码" v-model="userPassword" required>
        </div>
        <div id="loadInputRegister">
            <button @click="goToRegister" id="loadInputRegisterButton">点击这里注册</button>
        </div>
            <div id="loadInputButton">
                <button @click="clearForm"  id="loadInputButtonClear" >清空</button>
                <input type="submit" id="loadInputButtonLoad" value="登陆">
            </div>
        </form>
        <div class="position-container">
        <div v-if="showAlert" class="alert">
          <strong id="alertLabel">{{ alertMessage }}</strong>
          <button id="alertButton" @click="closeAlert">关闭</button>
        </div>
        </div>
    </div>
</template>

<script>
import axios from 'axios';
    export default{
        name:"loadInput",
        data(){
            return{
                userAccount:'',
                userPassword:'',
                errorMessage:'',
                showAlert:false,
                alertMessage:''
            };
        },
        
        methods:{
            async handleLogin(){
                if (!this.userAccount || !this.userPassword) {
                    this.showAlert = true;
                    this.alertMessage = '用户名或密码为空';
                    return
                }
                try {
                    const response = await axios.post('/user/user/login', {
                        userAccount: this.userAccount,
                        userPassword: this.userPassword
                    });
                    const userData=response.data;
                    this.$store.commit("setUserId",userData.userId);
                    this.$store.commit("setUserAccount",userData.userAccount);
                    this.$store.commit("setUserPassword",userData.userPassword);
                    this.$store.commit("setUserName",userData.userName);
                    this.$store.commit("setUserAvatar",userData.userAvatar);
                    this.$store.commit("setUserProfile",userData.userProfile);
                    this.$store.commit("setUserSignature",userData.userSignature);
                    this.$store.commit("setUserExperience",userData.userExperience);
                    this.$store.commit("setUserLevel",userData.userLevel);
                    this.$store.commit("setUserRole",userData.userRole);
                    this.$store.commit("setUserCreateTime",userData.createTime);
                    this.$store.commit("setUserUpdateTime",userData.updateTime);



                    const response0 = await axios.post('/business/conversation/query-list',{
                        userId:this.$store.state.userId,
                        userRole:this.$store.state.userRole,
                    })
                    this.$store.state.conversation=response0;
                    // 可以使用Vue Router进行页面跳转
                    // this.$router.push({ name: 'someRoute' });
                    console.log('Login successful:', response.data);
                    this.$router.push({name:'index'})
                } catch (error) {
                    if (error.response) {
                      // 服务器返回了一个状态码，范围在2xx之外
                      this.errorMessage = error.response.data.message || 'Login failed';
                    } else if (error.request) {
                      // 请求已经发出，但没有收到响应
                      this.errorMessage = 'No response from server';
                    } else {
                      // 其他错误（如设置请求时发生错误）
                      this.errorMessage = 'Error setting up request';
                    }
                    console.log(this.errorMessage)
                }
            },
            clearForm() {
                this.userAccount = '';
                this.userPassword = '';
                this.errorMessage = '';

            },
            closeAlert(){
                this.showAlert = false;
            },
            goToRegister(){
                this.$router.push({name:'register'})
            }


        }
    }
</script>

<style>
    #loadInput{
        width: 450px;
        background-color:#f6f6f6;
        border-radius: 25px;
        height: 350px;
        margin: 25px;

    }
    #loadInputUsername{
        width: 500px;
        height: 120px;
        float: left;
    }
    #loadInputUsernameLabel{
        width: 100px;
        height: 40px;
        background-color: #fbe74f;
        color: #1f1f1f;
        text-align: center;
        line-height: 40px;
        font-size: 25px;
        float: left;
        margin: 0px 5px;
        border-radius: 20px 20px 20px 20px;
    }
    #loadInputUsernameGet{
        width: 325px;
        height: 50px;
        float: left;
        margin-top: 40px;
        margin-left: 50px;
        border-radius: 25px;
        padding-left: 25px;
        font-size: 20px;
    }
    #loadInputPassword{
        width: 500px;
        height: 80px;
        float: left;
    }
    #loadInputPasswordLabel{
        width: 100px;
        height: 120px;
        background-color: yellow;
        text-align: center;
        line-height: 120px;
        font-size: 30px;
        float: left;
    }
    #loadInputPasswordGet{
        width: 325px;
        height: 50px;
        float: left;
        margin-top: 20px;
        margin-left: 50px;
        border-radius: 25px;
        padding-left: 25px;
        font-size: 20px;
        margin-bottom: 0px;
    }
    #loadInputRegisterLabel{
        width: 100px;
        height: 15px;
        margin-top: 33px;
        background-color: yellow;
        text-align: center;
        line-height: 15px;
        font-size: 15px;
        float: right;
    }
    #loadInputRegisterButton{
        width: 120px;
        height: 20px;
        float: right;
        margin-top: 0px;
        margin-right: 50px;
        padding:0px;
        border: none;
        font-size: 15px;
        background-color: #f6f6f6;
        line-height: 15px;
        color: #1f1f1f;
        cursor:pointer;
    }
    #loadInputButton{
        width: 500px;
        height: 100px;
        float: left;
    }
    #loadInputButtonClear{
        width: 150px;
        height: 50px;
        font-size: 25px;
        float: left;
        margin-top: 30px;
        margin-left: 50px;
        border-radius: 25px;
        border-style: none;
        background-color: #fbe74f;
        cursor:pointer;
    }
    #loadInputButtonLoad{
        width: 150px;
        height: 50px;
        font-size: 25px;
        float: right;
        margin-top: 30px;
        margin-right: 100px;
        border-radius: 25px;
        border-style: none;
        background-color: #fbe74f;
        cursor:pointer;

    }

    .alert{
        position: absolute;
        top: 50%;
        left: 50%;
        width: 300px;
        height: 200px;
        transform: translate(-50%,-50%);
        border: 2px solid #000;
        background-color: white;
        box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
        
    }
    #alertLabel{
        width: 300px;
        height: 150px;
        line-height: 150px;
        font-size: 30px;
        align-items: center;
        margin: 0px 25px;
    }
    #alertButton{
        display: block;
        width: 100px;
        height: 30px;
        margin: 10px 100px;
    }


</style>