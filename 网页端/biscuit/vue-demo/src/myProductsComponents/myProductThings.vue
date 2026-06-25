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
                    {{$store.state.username}}
                </div>
            </div>
        </div>
    <div id="index">
        
        <div id="indexShop">
            <ul id="indexShopUl">
                <li v-for="item in $store.state.myProductItem":key="item.id" >
                    <div class="indexShopItem" @click="goToProduct(item.id)">
                        <img src="../assets/label.png" alt="" id="indexShopItemImg">
                        <div id="indexShopItemTitle">商品名</div>
                        <div id="indexShopItemPrice">价格</div>
                    </div>
                </li>
            </ul>
        </div>
    </div>
    
</template>

<script>
    export default{
        name:"homeThings",
        methods:{
            goToIndex(){
                this.$router.push({name:'index'})
                this.$store.commit("changeIfMyProduct")
            },
            async goToInformation(){
                
                try {
                    const response = await axios.post('/business/conversation/query-list', {
                        userId:this.$store.state.userId,
                        userRole:this.$store.state.userRole,
                    });
                    const data=response.data;
                    this.$store.commit("setConversation",data);
                    this.$store.commit("changeIfMyProduct")
                    this.$router.push({name:'information'})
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
            async goToProduct(events,id){
                try {
                    const response = await axios.post('/business/produt/detail/{product_id}', {
                        productId:id
                    });
                    const data=response.data;
                    this.$store.commit("setProductId",data.productId)
                    this.$store.commit("setProductSellerId",data.productSellerId)
                    this.$store.commit("setProductTitle",data.productTitle)
                    this.$store.commit("setProductDetail",data.productDetail)
                    this.$store.commit("setProductBrand",data.productBrand)
                    this.$store.commit("setProductModel",data.productModel)
                    this.$store.commit("setProductPrice",data.productPrice)
                    this.$store.commit("setProductLocation",data.productLocation)
                    this.$store.commit("setProductStatus",data.productStatus)
                    this.$store.commit("setProductCreateTime",data.productCreateTime)
                    this.$store.commit("setProductSellerName",data.productSellerName)
                    this.$store.commit("setProductSellerLevel",data.productLevel)
                    this.$router.push({name:'product'})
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
            return{
                items:[{},{},{},{},{},{},{},{}],
            }
        }
    }
</script>

<style scoped>
    #index{
        width: 1200px;
        margin: 0 auto;
        padding: 0;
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
    #indexSelect{
        width: 1200px;
        background-color: pink;
        margin-top: 50px;
    }

    #indexAdd{
        width: 1200px;
        height: 50px;
        background-color: aqua;
    }
    #indexAddButton{
        width: 150px;
        height: 30px;
        float: right;
        margin-top: 10px ;
        margin-right: 0px;
        border: none;
    }
    #indexShop{
        width: 1200px;
        background-color: #ffffff;
        border-radius: 25px;
        padding: 15px;
    }
    #indexShopUl{
        list-style-type: none;
        padding: 0;
        margin: 0;
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(261px, 1fr));
        gap: 52px;
    }
    .indexShopItem{

        height: 350px;
        float: left;
    }
    #indexShopItemImg{
        width: 250px;
        height: 250px;
        border-radius: 25px;
    }
    #indexShopItemPrice{
        width: 50px;
        height: 50px;
        font-size: 20px;
        line-height: 50px;
        color: #eb5428;
        float:left;
    }
    #indexShopItemTitle{
        width: 200px;
        height: 50px;
        font-size: 25px;
        line-height: 50px;
        color: black;
    }
    #starButton{
        width: 25px;
        height: 25px;
        border-radius: 50%;
        float:right;
        margin-top: 10px;
        margin-right: 20px;
    }


</style>