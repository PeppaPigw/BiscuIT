<template>
    <div id="indexNavi">
            <div id="indexNaviApp">
                <div id="indexNaviAppImg" @click="goToIndex"></div>
                <div id="indexNaviAppTitle">
                    BiscuIT
                </div>
            </div>
            <div id="indexNaviUser">
                <div id="indexNaviUserImg">
                    <img :src="$store.state.userAvator" alt="" id="indexNaviUserImgValue" @click="goToInformation">
                </div>
                <div id="indexNaviUserName">
                    {{ $store.state.userName  }}
                </div>
            </div>
        </div>
        <button id="goToIndex" @click="goToIndex" v-if="!$store.state.ifMyProduct">
                返回主界面
            </button>
            <button id="goToMyProduct" @click="goToMyProduct" v-if="$store.state.ifMyProduct">
                返回主界面
            </button>
    <div id="index">
        <div id="imageFrame">
            <img :src="$store.state.productPicture" alt="图片显示失败" id="imageShow">
        </div>
        <div id="detailFrame">
            <div id="seller">
                <img :src="$store.state.sellerAvator" alt="" id="sellerAvator" @click="goToInformation">
                <div id="sellerInformation">
                    <div id="sellerName">{{$store.state.userName}}</div>
                    <div id="sellerLevel">{{ $store.state.userLevel }}</div>
                </div>
            </div>
            <div id="product">
            <div id="productPrice">{{$store.state.productPrice}}¥</div>
            <div id="productTitle"><h3>{{$store.state.productTitle}}</h3></div>
            <div id="productDetail">{{$store.state.productDetail}}</div>
            
            <div id="frame1">
                <div id="productFineness">{{getFineness()}}</div>
                <div id="productBrand">品牌：{{$store.state.productBrand}}</div>
            </div>
            <div id="frame2">
                <div id="productModel">型号：{{$store.state.productModel}}</div>
                <div id="productLocation">地址：{{getLocation()}}</div>
            </div>
            <div id="productStar">
                <button id="sellConversation" v-if="!$store.state.ifMyProduct" @click="createConversation">与卖家沟通</button>
                <button id="starButton" :class="{active:isActive}" @click="addStar" v-if="!$store.state.ifMyProduct">{{ getStarInformation() }}</button>
                <button id="adjustMyProductButton"  v-if="$store.state.ifMyProduct" @click="adjustMyProduct"></button>
            </div>
        </div>

        </div>
        
    </div>
    
</template>
<script>
    export default{
        name:"homeThings",
        data(){
            return{
                isActive:false,
                finenessOptions:[{id:0,name:"全新未拆封"},{id:1,name: "几乎全新"},{id:2,name: "轻度使用痕迹"}, {id:3,name:"明显使用痕迹"}],
                locationOptions:[
    {id:0,name:"丹枫园"},
    {id:1,name:"劲松园"},
    {id:2,name:"甘棠园"},
    {id:3,name:"勤园"},
    {id:4,name:"静园"},
    {id:5,name:"综教楼"},
    {id:6,name:"文萃楼"},
    {id:7,name:"徐特立图书馆"},
    {id:8,name:"疏桐园"},
    {id:9,name:"理教楼"},
    {id:10,name:"南操场"},
    {id:11,name:"博雅园"},
    {id:12,name:"至善园"},
    {id:13,name:"工训楼"}
  ],
            }
        },
        methods:{
            async createConversation(){
                try {
                    const response = await axios.post('/business/conversation/save', {
                        sellerId:$store.state.sellerId,
                        productId:$store.state.ProductId,
                        productPicture:$store.state.pictureId,
                    })
                    this.isActive=!this.isActive;
                    // 可以使用Vue Router进行页面跳转
                    // this.$router.push({ name: 'someRoute' });
                    console.log('Star successful:', response.data);
                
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
            getStarInformation(){
                for (product in this.$store.state.starProduct){
                    if(this.$store.state.productId==product.productId){
                        this.isActive=true;
                        return "取消收藏"
                    }
                }
                return "收藏"
            },
            goToIndex(){
                this.$router.push({name:'index'})
            },
            goToInformation(){
                this.$router.push({name:'information'})
            },
            getFineness(event){
                let count=0;
                for (let fineness in this.finenessOptions){
                    if (count==this.$store.state.productFineness){
                        return fineness.name
                    }
                    count++;
                }
            },
            getLocation(event){
                let count=0;
                for (let location in this.locationOptions){
                    if (count==this.$store.state.productLocation){
                        return location.name
                    }
                    count++;
                }
            },
            goToIndex(){
                this.$router.push({ name: 'index' });
            },
            goToMyProduct(){
                this.$router.push({ name: 'myProduct' });
            },
            adjustMyProduct(){
                this.$router.push({ name: 'adjustProduct' });
            },
            async addStar(){
                
                try {
                    if (!isActice){
                    const response = await axios.post('/business/star/star/{product_id}', {
                        product_id:this.$store.state.productId
                    })
                    this.isActive=!this.isActive;
                    // 可以使用Vue Router进行页面跳转
                    // this.$router.push({ name: 'someRoute' });
                    console.log('Star successful:', response.data);
                }else{
                    const response = await axios.post('/business/star/cancel-star/{product_id}', {
                        product_id:this.$store.state.productId
                    });
                    this.isActive=!this.isActive;
                    // 可以使用Vue Router进行页面跳转
                    // this.$router.push({ name: 'someRoute' });
                    console.log('Cancel star successful:', response.data);
                }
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
        }
    }
</script>

<style scoped>
    #index{
        width: 1200px;
        margin: 20px auto;
        padding: 0;
        border-radius: 25px;
        padding: 20px;
        background-color: white;
        height: 600px;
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
    #imageFrame{
        width:500px;
        height:600px;
        background-color:#f6f6f6;
        border-radius: 25px;
        float:left;
    }
    #detailFrame{
        width:700px;
        float:right;
        background-color: white;
    }
    #seller{
        width: 700px;
        height: 150px;
        background-color: #f6f6f6;
        border-radius: 25px;
        margin-left: 10px;
    }
    #sellerInformation{
        width: 200px;
        height: 100px;
        float: left;
        margin: 25px;
    }
    #sellerAvator{
        width: 100px;
        height: 100px;
        background-size: contain;
        float: left;
        border-radius: 50px;
        margin: 25px;
    }
    #sellerName{
        width: 200px;
        height: 70px;
        line-height: 70px;
        font-size: 25px;
        float: left;
        margin-left: 0;
        margin-bottom: 0;
    }
    #sellerLevel{
        width: 100px;
        height: 30px;
        line-height: 20px;
        font-size: 15px;
        float: left;
        margin-top: 0;
        margin-left: 25px;
    }
    #product{
        width: 700px;
        height: 425px;
        background-color: #f6f6f6;
        margin-top: 25px;
        border-radius: 25px;
        margin-left: 10px;
    }
    #productPrice{
        color:  #eb5428;
        width: 200px;
        height: 50px;
        margin-top: 20px;
        margin-left: 25px;
        line-height: 50px;
        font-size: 25px;
        float: left;
    }
    #productTitle{
        width: 600px;
        height: 100px;
        margin-top: 20px;
        font-size: 20px;
        float: left;
    }
    #productDetail{
        width: 600px;
        height: 70px;
        margin-top: 10px;
        float: left;
        font-size: 15px;
    }
    #frame1{
        width: 600px;
        height: 50px;
        float: left;
    }
    #frame2{
        width: 600px;
        height: 50px;
        float: left;
    }
    #productFineness{
        width: 300px;
        height: 50px;
        float: left;
        line-height: 50px;
        font-size: 15px;
    }
    #productBrand{
        width: 300px;
        height: 50px;
        float: left;
        line-height: 50px;
        font-size: 15px;
    }
    #productModel{
        width: 300px;
        height: 50px;
        float: left;
        line-height: 50px;
        font-size: 15px;
    }
    #productLocation{
        width: 300px;
        height: 50px;
        float: left;
        line-height: 50px;
        font-size: 15px;
    }

    #starLabel{
        float: left;
    }
    #productStar{
        float: left;
    }
    #starButton{
        width: 150px;
        height: 50px;
        border-radius: 25px;
        float:left;
        margin-left: 100px;
        background-color: white;
        border: none;
        font-size: 20px;
    }
    #starButton.active{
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
    #sellConversation{
        width: 150px;
        height: 50px;
        background-color: #fbe74f;
        border-radius: 25px;
        border: none;
        font-size: 20px;
        float: left;
        cursor: pointer;
        margin-left: 100px;
    }
    #adjustMyProductButton{
        width: 150px;
        height: 50px;
        background-color: #fbe74f;
        border-radius: 25px;
        border: none;
        font-size: 20px;
        float: left;
        cursor: pointer;
        margin-left: 150px;
    }
    #goToMyProduct{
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
    #imgShow{
        width: 500px;
        height: 500px;
        object-fit: contain;
    }


</style>