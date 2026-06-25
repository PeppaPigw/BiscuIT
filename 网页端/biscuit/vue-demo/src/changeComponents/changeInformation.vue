<template>
    <div id="modifyInputLabel">
            <div id="modifyInputLabelImg" @click="goToIndex"></div>
            <div id="modifyInputLabelTitle">
                BiscuIT
            </div>
        </div>
    <div id="modifyInput">
        <img v-if="avatarUrl" :src="avatarUrl" alt="Avatar" id="showAvator" />
            <input type="file" @change="handleFileChange" multiple accept="image/*" style="display: none;" id="fileElem">
            <button v-if="!ifSelected" id="addPictureButton" @click="handleAddButton">+</button>
        <form @submit.prevent="handleModify">
        <div id="modifyInputForm">

            <div id="modifyInputFormUsername">
                <input type="text" id="modifyInputFormUsernameGet" placeholder="用户名" v-model="userName" required>
            </div>
            <div id="modifyInputFormPassword">
                <input type="text" id="modifyInputFormProfileGet" placeholder="简介" v-model="userProfile" required>
            </div>
            <div id="modifyInputFormConfirm">
                <input type="text" id="modifyInputFormSignatureGet" placeholder="签名" v-model="userSignature" required>
            </div>
            <div id="modifyInputFormButton">
                <button type="submit" id="modifyInputFormButtonUpdate">修改</button>
                <button @click="goBack" id="changeGoBackButton">重置</button>
                <button @click="goToInformation" id="modifyInputFormButtonBack">返回</button>
            </div>
        </div>
        </form>
    </div>
</template>

<script>
import axios from 'axios';
    export default{
        name:"changeInformation",
        data(){
            return{
                avatarUrl:'',
                errorMessage:'',
                selectedFile:null,
                ifSelected:false,
                userName:'',
                userProfile:'',
                userSignature:'',
            };
        },
        methods:{
            goBack(){
                this.avatarUrl='';
                this.errorMessage='';
                this.selectedFile=null;
                this.ifSelected=false;
                this.userName='';
                this.userProfile='';
                this.userSignature='';
            },
            handleAddButton(){
                document.getElementById('fileElem').click();
            },
            goToIndex(){
                this.$router.push({name:'index'})
            },
            goToInformation(){
                this.$router.push({name:'information'})
            },
            handleModify() {
              if (!this.userAccount || !this.userProfile || !this.userSignature) {
              this.errorMessage = '所有字段都是必填的！';
              return;
            }
 
           // 模拟发送注册请求到后端
            axios.post('/user/user/modify', {
              userName: this.userName,
              userProfile: this.userProfile,
              userSignature:this.userSignature,
            })
            .then(response => {
              alert('注册成功！');
              gotoInformation();
            })
            .catch(error => {
              // 在这里处理错误响应
              this.errorMessage = '修改失败，请重试。';
              console.error(error);
            });
          },
          goToInformation() {
            // 跳转到登录界面，这里我们简单地通过更改URL来模拟
            this.$router.push({name:"information"});
          },
          handleFileChange(event) {
      this.selectedFile = event.target.files[0];
      if(this.selectedFile){
        const reader = new FileReader();
        reader.onload = (e)=> {
            this.avatarUrl=e.target.result;
        };
        reader.readAsDataURL(this.selectedFile);
      }
      this.ifSelected=true;
    },
    async uploadAvatar() {
      if (!this.selectedFile) {
        alert('请选择一个文件！');
        return;
      }
 
      const formData = new FormData();
      formData.append('file', this.selectedFile);
 
      try {
        const response = await axios.post('/user/user/upload-avatar', formData, {
          headers: {
            'Content-Type': 'multipart/form-data'
          }
        });
 
        // 假设后端返回的数据中有一个userAvatar字段是头像的URL
        if (response.data && response.data.userAvatar) {
          this.avatarUrl = response.data.userAvatar; // 更新头像URL（如果需要预览）
          // 这里可以添加额外的逻辑，比如将头像URL保存到Vuex或localStorage中
          alert('图片上传成功！');
        } else {
          alert('图片上传失败，请重试！');
        }
      } catch (error) {
        console.error('上传图片时发生错误：', error);
        alert('上传图片时发生错误，请检查网络连接或重试！');
      }
    }
        }
    }

</script>

<style scoped>
    #modifyInput{
        width: 800px;
        height: 600px;
        background-color: white;
        border-radius: 25px;
        margin: 0 auto;
    }
    #modifyInputLabel{
        padding-top: 0px;
        padding-left: 0px;
        width: 100%;
        height: 100px;
        margin: 0px 0px;
        background-color: #fbe74f;
    }
    #modifyInputLabelImg{
        width: 100px;
        height: 100px;
        background-image: url(../assets/label.png);
        background-size: contain;
        float: left;
    }
    #modifyInputLabelTitle{
        width: 200px;
        height: 100px;
        line-height: 100px;
        font-size: 50px;
        text-align: center;
        float: left;
    }
    #modifyInputForm{
        width: 600px;
        height: 800px;
        margin: 50px auto;
    }
    #modifyInputFormUsername{
        width: 500px;
        height: 120px;
        float: left;
        margin-top: 0px;
    }
    #modifyInputFormUsernameGet{
        width: 400px;
        height: 50px;
        float: right;
        margin-top: 35px;
        margin-right: 10px;
        border-radius: 25px;
        padding-left: 25px;
        font-size: 20px;
    }
    #modifyInputFormPassword{
        width: 500px;
        height: 120px;
        float: left;
    }
    #modifyInputFormProfileGet{
        width: 400px;
        height: 50px;
        float: right;
        margin-top: 35px;
        margin-right: 10px;
        border-radius: 25px;
        padding-left: 25px;
        font-size: 20px;
    }
    #modifyInputFormConfirm{
        width: 500px;
        height: 120px;
        float: left;
    }
    #modifyInputFormSignatureGet{
        width: 400px;
        height: 50px;
        float: right;
        margin-top: 35px;
        margin-right: 10px;
        border-radius: 25px;
        padding-left: 25px;
        font-size: 20px;
    }
    
    #modifyInputFormButton{
        width: 800px;
        height: 100px;
        float: left;
    }
    #modifyInputFormButtonUpdate{
        width: 120px;
        height: 50px;
        font-size: 25px;
        float: left;
        margin: 30px 40px;
        border-radius: 25px;
        background-color: #fbe74f;
        border: none;

    }
    #modifyInputFormButtonBack{
        width: 120px;
        height: 50px;
        font-size: 25px;
        float: left;
        margin: 30px;
        border-radius: 25px;
        background-color: #fbe74f;
        border: none;
    }
    #changeGoBackButton{
        width: 120px;
        height: 50px;
        font-size: 25px;
        float: left;
        margin: 30px 40px;
        border-radius: 25px;
        background-color: #fbe74f;
        border: none;
    }
    #addPictureButton{
        width: 100px;
        height: 100px;
        border-radius: 50px;
        margin: 25px;
        font-size: 40px;
        background-color: #f6f6f6;
        border:none;
        float: left;
        margin-left: 320px;
    }
    #showAvator{
        width: 100px;
        height: 100px;
        border-radius: 50px;
        object-fit: cover;
        float: left;
        margin-top: 25px;
        margin-left: 25px;
        margin-left: 320px;
    }



</style>