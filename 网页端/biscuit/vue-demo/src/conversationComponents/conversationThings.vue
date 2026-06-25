<template>
                <div id="indexNavi">
            <div id="indexNaviApp">
                <div id="indexNaviAppImg"></div>
                <div id="indexNaviAppTitle">
                    BiscuIT
                </div>
            </div>
            <div id="indexNaviUser">
                <div id="indexNaviUserImg">
                    <img :src="$store.state.userAvator" alt="" id="indexNaviUserImgValue">
                </div>
                <div id="indexNaviUserName">
                    {{$store.state.username}}
                </div>
            </div>
        </div>
        <button id="goToIndex" @click="goToInformation">
                返回主界面
            </button>    
    
    <div class="chat-container">
      <button id="finishOrder" @click="finishOrder">确认完成出售</button>
      <div class="messages">
        <div v-for="(message, index) in $store.state.message" :key="index" class="message">
          <span class="timestamp">{{ formatTimestamp(message.timestamp) }}</span>
          <p v-if="message.fromId==$store.state.userId">{{ message.text }}</p>
          <p v-if="!(message.fromId==$store.state.userId)" class="toMessage">{{ message.text }}</p>
        </div>
        <div v-for="(message, index) in messages" :key="index" class="message">
          <span class="timestamp">{{ formatTimestamp(message.timestamp) }}</span>
          <p v-if="message.fromId==$store.state.userId">{{ message.text }}</p>
          <p v-if="!(message.fromId==$store.state.userId)" class="toMessage">{{ message.text }}</p>
        </div>
      </div>
      <div class="input-container">
        <input
          v-model="newMessage"
          @keyup.enter="sendMessage"
          placeholder="Type a message..."
        />
        <button @click="sendMessage">Send</button>
      </div>
    </div>
  </template>
  
  <script>
  export default {
    data() {
      return {
        messages: [],
        newMessage: '',
      };
    },
    methods: {
        goToInformation(){
                this.$router.push({name:'information'})
            },
        async sendMessage() {
        if (this.newMessage.trim()) {
          const timestamp = new Date().toLocaleTimeString();
          this.messages.push({ text: this.newMessage, timestamp });
          this.newMessage = '';
        }
        try {
                const response = await axios.post('/business/message/save', {
                        toId:$store.state.message.sellerId,
                        productId:$store.state.message.productId,
                        conversationId:$store.state.message.conversationId,
                        messageContent:this.newMessage,
                        type:0,
                    });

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
      formatTimestamp(timestamp) {
        // Format the timestamp as needed
        return timestamp;
      },
      async finishOrder(){
        try {
                const response = await axios.post('/business/product/finish-order', {
                        productId:$store.state.productId,
                        sellerId:$store.state.sellerId,
                        buyerId:$store.state.buyerId,
                    });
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
  };
  </script>
  
  <style scoped>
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
    #indexNaviUser{
        padding-top: 0px;
        padding-left: 0px;
        width: 300px;
        height: 100px;
        margin-top: 0px;
        margin-right: 0px;
        float: right;
    }
    #indexNaviUserImg{
        width: 50px;
        height: 50px;
        overflow: hidden;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 25px;
        float: left;
        cursor: pointer;
    }
    #indexNaviUserImgValue{
        width: 100%;
        height: 100%;
        object-fit: cover;
        border-radius: inherit;
    }
    #indexNaviUserName{
        width: 100px;
        height: 100px;
        line-height: 100px;
        font-size: 30px;
        text-align: center;
        float: left;
    }
    #showAvator{
        width:100px;
        height: 100px;
        object-fit: cover;
    }
  .chat-container {
    width: 600px;
    margin: 20px auto;
    border-radius: 25px;
    background-color: white;
    padding: 10px;
    border-radius: 5px;
    position: relative;
  }
  
  .messages {
    margin-top: 30px;
    height: 600px;
    overflow-y: auto;
    border-bottom: 1px solid #ccc;
    padding-bottom: 10px;

  }
  
  .message {
    display: flex;
    justify-content: space-between;
    margin-bottom: 10px;
  }
  
  .timestamp {
    font-size: 0.8em;
    color: #777;
  }
  
  .input-container {
    display: flex;
  }
  
  input {
    flex: 1;
    padding: 5px;
    border: 1px solid #ccc;
    border-radius: 5px;
  }
  
  button {
    padding: 5px 10px;
    margin-left: 10px;
    border: none;
    background-color: #fcf955;
    color: black;
    border-radius: 5px;
    cursor: pointer;
  }
  
  button:hover {
    background-color: #fbe74f;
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
    .toMessage{
        margin-left: 30px;
    }
    #finishOrder{
        position: absolute;
        right: 20px;
    }
  </style>