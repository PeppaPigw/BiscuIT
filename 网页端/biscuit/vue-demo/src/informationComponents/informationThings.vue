<template>
            <div id="indexNavi">
            <div id="indexNaviApp">
                <div id="indexNaviAppImg" @click="goToIndex"></div>
                <div id="indexNaviAppTitle">
                    BiscuIT
                </div>
            </div>
        </div>
        <button id="goToIndex" @click="goToIndex">
                返回主界面
            </button>
    <div id="index">
        <div id="person">
            <div id="personImg">
                <img :src="$store.state.userAvator" alt="" id="personImgValue">
            </div>
            <div id="personName">
                {{ this.$store.state.userName }}
            </div>
            <div id="personLevel">
                {{ this.$store.state.userLevel }}.lv
            </div>
            <button id="personInformation" @click="goToChange">修改个人信息</button>
            <button id="personStar" @click="goToStar">我的收藏</button>
            <button id="personProduct" @click="goToMyProduct">我的商品</button>
            <button id="about">关于我们</button>
        </div>
        <div id="conversation">
            <ul id="conversationList">
                <li v-for="item in $store.state.conversation" class="conversationLi" :key="item.conversationId">
                    <div class="conversationItem" @click="goToConversation,item.conversationId">
                        <img src="../assets/label.png" alt="" id="conversationImg">
                        <div id="conversationImformation">
                            <div id="conversationName">{{ item.chatterAvatar }}</div>
                            <div id="conversationTime">{{ item.createTime }}</div>
                            <div id="conversationMessage">{{ item.lastMessage }}</div>
                        </div>
                    </div>
                </li>
            </ul>
        </div>
    </div>
        
    
</template>

<script>
    export default{
        name:"informationThings",
        methods:{
            async goToConversation(state,conversationId){
                this.$router.push({name:'index'});
                $store.state.commit("setConversationId",conversationId)
                try {
                    const response = await axios.post('/business/message/query-list', {
                        conversationId:this.$store.state.conversationId,
                        userRole:this.$store.state.userRole
                    });
                    this.$router.push({name:'conversation'})
                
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
            goToIndex(){
                this.$router.push({name:'index'})
            },
            goToInformation(){
                this.$router.push({name:'information'})
            },
            goToChange(){
                this.$router.push({name:'change'})
            },
            async goToStar(){
                
                try {
                    const response = await axios.post('/business/star/stars',{
                        userId:this.$store.state.userId
                    });
                    const data=response.data;
                    this.$store.commit("setStarProductItem",data)
                    this.$router.push({name:'star'})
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
            async goToMyProduct(){
                try {
                    const response = await axios.post('/business/product/myProduct', {
                        userId:this.$store.state.userId
                    });
                    const data=response.data;
                    this.$store.commit("setMyProductItem",data);
                    this.$store.commit("changeIfMyProduct")
                    this.$router.push({name:'myProduct'})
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
                

            }
        },
        data(){

        }
    }
</script>

<style scoped>
    #index{
        width: 1200px;
        height: 700px;
        margin: 0 auto;
        padding: 0;
        background-color: white;
        border-radius: 25px;
        margin-top: 20px;
    }
    #indexNavi{
        width: 100%;
        height: 100px;
        background-color: #fbe74f;
    }
    #indexNaviApp{
        padding-top: 0px;
        padding-left: 0px;
        width: 300px;
        height: 100px;
        margin: 0px 0px;
        float: left;
    }
    #indexNaviAppImg{
        width: 100px;
        height: 100px;
        background-image: url(../assets/label.png);
        background-size: contain;
        float: left;
    }
    #indexNaviAppTitle{
        width: 200px;
        height: 100px;
        line-height: 100px;
        font-size: 50px;
        text-align: center;
        float: left;
    }
    #goToIndex{
        width: 100px;
        height: 50px;
        float: left;
        position:absolute;
        top: 140px;
        left: 10px;
        background-color: #fbe74f;
        border: none;
        border-radius: 25px;
    }
    #person{
        width: 480px;
        height: 600px;
        background-color: #f5f7f9;
        margin: 20px;
        float: left;
        border-radius: 25px;
        
    }
    #conversation{
        width: 640px;
        height: 600px;
        background-color: #f5f7f9;
        float: right;
        border-radius: 25px;
        margin: 20px;
    }
    #personImg{
        width: 150px;
        height: 150px;
        overflow: hidden;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 75px 160px 30px 160px;
        float: left;
    }
    #personImgValue{
        width: 100%;
        height: 100%;
        object-fit: cover;
        border-radius: inherit;
    }
    #personName{
        width: 200px;
        height: 50px;
        line-height: 50px;
        font-size: 25px;
        margin: 0px 135px;
        float: left;
        text-align: center;
    }
    #personLevel{
        width: 200px;
        height: 50px;
        line-height: 50px;
        font-size: 20px;
        text-align: center;
        margin: 0px 135px;
        float: left
    }
    #personInformation{
        width: 180px;
        height: 80px;
        float: left;
        margin: 30px;
        font-size: 24px;
        line-height: 80px;
        background-color: #fbe74f;
        border-radius: 40px;
        border: none;
        cursor: pointer;
    }
    #personStar{
        width: 180px;
        height: 80px;
        float: left;
        font-size: 24px;
        line-height: 80px;
        margin: 30px;
        background-color: #fbe74f;
        border-radius: 40px;
        border: none;
        cursor: pointer;
    }
    #personProduct{
        width: 180px;
        height: 80px;
        float: left;
        margin: 30px;
        margin-top: 0px;
        font-size: 24px;
        line-height: 80px;
        background-color: #fbe74f;
        border-radius: 40px;
        border: none;
        cursor: pointer;
    }
    #about{
        width: 180px;
        height: 80px;
        float: left;
        margin: 30px;
        margin-top: 0px;
        font-size: 24px;
        line-height: 80px;background-color: #fbe74f;
        border-radius: 40px;
        border: none;
        cursor: pointer;
    }
    #conversation{
        overflow-y: auto;
        overflow-x: hidden;
    }
    #conversationList{
        list-style-type: none;
        padding: 0px;
        overflow-y: auto;
    }
    .conversationLi{
        width: 640px;
        height: 80px;
        background-color:white;
        margin: 0px;
        margin-top: 0px;

    }
    #conversationImg{
        width: 80px;
        height: 80px;
        border: 8px white solid;
        box-sizing: border-box;
        float: left;
    }
    #conversationName{
        width: 200px;
        height: 50px;
        background-color: white;
        float: left;
        font-size: 30px;
        line-height: 50px;
        padding-left: 10px;
    }
    #conversationTime{
        height: 30px;
        background-color: white;
        float: right;
        font-size: 15px;
        line-height: 30px;
        padding-right: 10px;
        color: gainsboro;
    }
    #conversationMessage{
        height: 30px;
        width: 550px;
        float: left;
        background-color: white;
        color: grey;
        line-height: 30px;
        margin-left: 10px;
    }

</style>