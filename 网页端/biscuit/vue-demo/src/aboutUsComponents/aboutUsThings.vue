<template>
            <div id="indexNavi">
            <div id="indexNaviApp">
                <div id="indexNaviAppImg"></div>
                <div id="indexNaviAppTitle">
                    BiscuIT
                </div>
            </div>
        </div>
        <button @click="goToInformation" id="goToInformation">返回</button>
        <div id="about">
            <div class="aboutLi">
                <img src="../assets/profile/jiang.jpg" alt="" class="aboutImg">
                <div class="aboutName">江浩正</div>
                <div class="aboutType">北京理工大学计算机学院</div>
                <div class="aboutCom">jhz0602@163.com</div>
            </div>
            <div class="aboutLi">
                <img src="../assets/profile/quixotica11y.jpg" alt="" class="aboutImg">
                <div class="aboutName">王麒宇</div>
                <div class="aboutType">北京理工大学计算机学院</div>
                <div class="aboutCom">peppapigwqy@163.com</div>
            </div>
            <div class="aboutLi">
                <img src="../assets/profile/cai.jpg" alt="" class="aboutImg">
                <div class="aboutName">蔡昊展</div>
                <div class="aboutType">北京理工大学计算机学院</div>
                <div class="aboutCom">1848961194@qq.com</div>
            </div>
            <div class="aboutLi">
                <img src="../assets/profile/yang.jpg" alt="" class="aboutImg">
                <div class="aboutName">杨宸楷</div>
                <div class="aboutType">北京理工大学计算机学院</div>
                <div class="aboutCom">17380672612@163.com</div>
            </div>
        </div>
</template>

<script>
    export default{
        name:"loadLabel",
        methods:{
            goToInformation(){
                this.$router.push({name:'information'})
            }
        }
    }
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

    #goToInformation{
        width:100px;
        height: 50px;
        background-color: #fbe74f;
        border-radius: 25px;
        font-size: 20px;
        border:none;
        cursor: pointer;
        position: absolute;
    }
    #about{
        width: 800px;
        margin: 0 auto;
        background-color: white;
    }
    .aboutLi{
        width: 800px;
        height: 200px;
        margin-top: 20px;
        background-color:#f6f6f6;
        border-radius: 25px;
    }
    .aboutImg{
        width:200px;
        height:200px;
        border-radius: 100px;
        object-fit: cover;
        float:left;
    }
    .aboutName{
        width: 600px;
        height: 100px;
        line-height: 100px;
        float: left;
        font-size: 30px;
    }
    .aboutType{
        width: 600px;
        height: 50px;
        line-height: 50px;
        color: grey;
        float: left;
    }
    .aboutCom{
        width: 600px;
        height: 50px;
        line-height: 50px;
        float: left;
        color: grey;
    }

</style>