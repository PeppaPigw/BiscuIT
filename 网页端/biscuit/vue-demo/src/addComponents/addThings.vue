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
                    <img :src="$store.state.userAvatar" alt="" id="indexNaviUserImgValue">
                </div>
                <div id="indexNaviUserName">
                    {{$store.state.username}}
                </div>
            </div>
        </div>
        <button @click="backToHome" id="backToHomeButton">返回首页</button>
    <div id="index">
        <div id="addPicture">
            <img v-if="avatarUrl" :src="avatarUrl" alt="Avatar" id="showAvator" />
            <input type="file" @change="handleFileChange" multiple accept="image/*" style="display: none;" id="fileElem">
            <button id="addPictureButton" @click="handleAddButton">+</button>
        </div>
        <div id="addSelectLabel">
        选择添加商品种类
    </div>
    <div id="indexSelect">
            <div id="select1" v-for="(level1,index) in typeCategories":key="level1.typeName">
                <label class="selectLabel" >
                    <span v-if="level1.typeName===selectedLevel1" style="font-weight: 700">
                        {{level1.typeName}}
                    </span>
                    <span v-if="level1.typeName!==selectedLevel1" style="color:black">
                        {{level1.typeName}}
                    </span>
                <input
                    type="radio"
                    :id="'level1-' + level1.typeName"
                    v-model="selectedLevel1"
                    :value="level1.typeName"
                    @change="updateSelectedLevel1"
                    style="display: none;"
                />
                </label>
            </div>
            <div  v-for="(level1,index) in typeCategories":key="level1.typeName">
            <div  v-if="level1.typeName===selectedLevel1">
                <div id="select2" v-for="(level2,subIndex) in level1.subcategories":key=level2.typeName>
                    <label class="selectLabel">
                        <span v-if="level2.typeName===selectedLevel2" style="font-weight: 700">
                        {{ level2.typeName }}
                    </span>
                    <span v-if="level2.typeName!==selectedLevel2" style="color:black">
                        {{ level2.typeName }}
                    </span>
                    <input
                    type="radio"
                    :id="'level2-' + level2.typeName"
                    v-model="selectedLevel2"
                    :value="level2.typeName"
                    @change="updateSelectedLevel2"
                    style="display: none;"
                    />
                    </label>
                </div>
            </div>
            </div>
            <div  v-for="(level1,index) in typeCategories":key="level1.typeName">
            <div  v-if="level1.typeName===selectedLevel1">
                <div id="select2" v-for="(level2,subIndex) in level1.subcategories":key=level2.typeName>
                    <div  v-if="level2.typeName===selectedLevel2">
                        <div id="select2" v-for="(level3,subIndex) in level2.nextcategories":key=level3.typeName>
                    <label class="selectLabel">
                        <span v-if="level3.typeName===selectedLevel3" style="font-weight: 700">
                        {{ level3.typeName }}
                    </span>
                    <span v-if="level3.typeName!==selectedLevel3" style="color:black">
                        {{ level3.typeName }}
                    </span>
                    <input
                    type="radio"
                    :id="'level3-' + level3.typeName"
                    v-model="selectedLevel3"
                    :value="level3.typeName"
                    @change="updateSelectedLevel3"
                    style="display: none;"
                    />
                    </label>
                </div>
            </div>
                </div>
            </div>
            </div>
        </div>
        <div id="informationForm">
        <div id="title">
            <label id="titleLabel">商品标题（不超过20字）</label>
            <input type="text" id="titleInput" placeholder="不能为空" v-model=title>
        </div>
        <div id="detail">
            <label id="detailLabel">商品介绍（不超过200字）</label>
            <input type="text" id="detailInput" placeholder="不能为空" v-model=detail>
        </div>
        <div id="fineness">
            <label id="finenessLabel">商品成色</label>
            <select id="finenessSelect" v-model="selectedFineness">
            <option v-for="option in finenessOptions" :key="option.id" :value="option.id">
              {{ option.name }}
            </option>
            </select>
        </div>
        <div id="brand">
            <label id="brandLabel">商品品牌</label>
            <input type="text" id="brandInput" v-model=brand>
        </div>
        <div id="model">
            <label id="modelLabel">商品型号</label>
            <input type="text" id="modelInput" v-model=model>
        </div>
        <div id="price">
            <label id="priceLabel">商品价格（元）</label>
            <input type="number" id="priceInput" placeholder="不能为空" v-model=price min='0' max='99999999'>
        </div>
        <div id="location">
            <label id="locationLabel">地点</label>
            <select id="locationSelect" v-model="selectedLoaction">
            <option v-for="option in locationOptions" :key="option.id" :value="option.id">
              {{ option.name }}
            </option>
            </select>
        </div>
        <button @click="addProduct" id="submitButton">提交</button>
        <div class="position-container">
        <div v-if="showAlert" class="alert">
          <strong id="alertLabel">{{ alertMessage }}</strong>
          <button id="alertButton" @click="closeAlert">关闭</button>
        </div>
        </div>
    </div>
    </div>
    
    
    
</template>

<script>

    export default{
        name:"addThings",
        methods:{
            handleAddButton(){
                document.getElementById('fileElem').click();
            },
            closeAlert(){
                this.showAlert=false;
            },
            async addProduct(){
                if (!this.title || !this.detail||!this.price) {
                    this.showAlert = true;
                    this.alertMessage = '标题或介绍为空';
                    return
                }
                try {
                    const response = await axios.post('/business/product/add', {
                        sellerID:this.$store.userId,
                        categoryName:this.selectedLevel3,
                        title:this.title,
                        detail:this.detail,
                        fineness:this.selectedFineness,
                        brand:this.brand,
                        model:this.model,
                        price:this.price,
                        location:this.selectedLocation
                    });
                    this.showAlert = true;
                    this.alertMessage = '上架成功';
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
            backToHome(){
                this.$router.push({name:'index'})
            },
            updateSelectedLevel1(event){
                
                for(let level1 in this.typeCategories){
                    let level1Value=this.typeCategories[level1]
                    if (this.selectedLevel1==level1Value.typeName){
                        this.selectedLevel2=level1Value.subcategories[0].typeName
                        for(let level2 in level1Value.subcategories){
                        let level2Value=level1Value.subcategories[level2]
                        if (this.selectedLevel2==level2Value.typeName){
                            this.selectedLevel3=level2Value.nextcategories[0].typeName
                        }
                    }
                    }
                    
                    
                }
            },
            updateSelectedLevel2(events){
                for(let level1 in this.typeCategories){
                    let level1Value=this.typeCategories[level1]
                    if(this.selectedLevel1==level1Value.typeName){
                        for(let level2 in level1Value.subcategories){
                        let level2Value=level1Value.subcategories[level2]
                        if (this.selectedLevel2==level2Value.typeName){
                            this.selectedLevel3=level2Value.nextcategories[0].typeName
                        }
            }
        }
                }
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
        },
        data(){
            return{
                title:'',
                detail:'',
                brand:'',
                model:'',
                price:0,
                selectedFile: null,
                avatarUrl: '', // 用于存储上传后的头像URL（如果需要预览）
                showAlert:false,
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
                selectedFineness:null,
                selectedLocation:null,
                items:[{},{},{},{},{},{},{},{}],
                selectedLevel1:"数码产品",
                selectedLevel2:"手机",
                selectedLevel3:"苹果手机",
                typeCategories:[
                    {
                        typeName:"数码产品",
                        subcategories:[
                            {
                                typeName:"手机",
                                nextcategories:[{typeName:"苹果手机",},
                                               {typeName:"三星手机",},
                                               {typeName:"华为手机",},
                                               {typeName:"小米手机",},
                                               {typeName:"一加手机",},
                                               {typeName:"荣耀手机",},
                                               {typeName:"OPPO 手机",},
                                               {typeName:"VIVO 手机",},
                                               {typeName:"Realme 手机",},
                                               {typeName:"IQOO 手机",},
                                               {typeName:"其他手机"},]
                            },
                            {
                                typeName:"电脑",
                                nextcategories:[{typeName:"办公本",}, {typeName:"平板电脑",},{typeName:"游戏本",}, {typeName:"轻薄本",},{typeName:"台式机",}, {typeName:"其他电脑"},]
                            },
                            {
                                typeName:"影音数码",
                                nextcategories:[{typeName:"蓝牙耳机",},{typeName: "有线耳机",},{typeName: "音响",}, {typeName:"收音机",}, {typeName:"录音笔", },{typeName:"麦克风",},{typeName: "其他影音"},]
                            },
                            {
                                typeName:"智能设备",
                                nextcategories:[{typeName:"智能手表",},
                                                {typeName:"智能音箱",},
                                                {typeName:"智能手环",},
                                                {typeName: "VR/AR",},
                                                {typeName:"无人机",},
                                                {typeName:"智能机器人",},
                                                {typeName: "电子词典",},
                                               {typeName:"翻译机",},
                                                {typeName:"电子书",},
                                                {typeName:"其他智能设备",},
                                                {typeName:"学习机"},]
                            },
                            {
                                typeName:"摄影设备",
                                nextcategories:[{typeName:"拍立得",},{typeName: "单反相机",},{typeName:"CCD", },{typeName:"数码相机",}, {typeName:"微单相机",},{typeName: "胶卷相机",}, {typeName:"镜头",},{typeName:"其他摄影设备"},]
                            },
                            {
                                typeName:"电脑配件",
                                nextcategories:[{typeName:"键盘",},
                                               {typeName:"鼠标",},
                                               {typeName: "显示器",},
                                               {typeName:  "CPU",},
                                               {typeName:"显卡",},
                                               {typeName: "硬盘",},
                                               {typeName: "内存",},
                                               {typeName: "机箱",},
                                                {typeName:"散热器",},
                                                {typeName: "电源",},
                                                {typeName: "U 盘",},
                                                {typeName: "摄像头",},
                                                {typeName:  "其他电脑配件"},]
                            },
                            {
                                typeName:"数码配件",
                                nextcategories:[{typeName:"手机壳"}, {typeName:"充电宝"},{typeName: "移动硬盘"},{typeName: "贴膜", },{typeName:"数据线", },{typeName:"存储卡", },{typeName:"胶片胶卷", },{typeName:"相纸", },{typeName:"其他数码配件"},]
                            },
                            {
                                typeName:"办公设备",
                                nextcategories:[{typeName:"打印机",}, {typeName:"投影仪",}, {typeName:"其他办公设备"},]
                            },
                            {
                                typeName:"网络设备",
                                nextcategories:[{typeName:"路由器",}, {typeName:"宽带", },{typeName:"随身 WiFi",},{typeName: "交换机", },{typeName:"NAS", },{typeName:"光纤网线",},{typeName:"网卡",},{typeName: "其他网络设备"},]
                            },
                        ]
                    },
                    {
                        typeName:"服饰",
                        subcategories:[
                            {
                                typeName:"女装",
                                nextcategories:[{typeName:"连衣裙"},
        {typeName:"半身裙",},
        {typeName: "女士 T 桖",},
        {typeName: "女士衬衫",},
        {typeName: "女士西装",},
        {typeName:"女士风衣",},
        {typeName: "女裤",},
        {typeName:"女士外套",},
        {typeName:"女士毛衣",},
        {typeName:"女士卫衣",},
        {typeName:"其他女装"},]
                            },
                            {
                                typeName:"女鞋",
                                nextcategories:[{typeName:"女式拖鞋",},
        {typeName:"女士老爹鞋",},
        {typeName:"高跟鞋",},
        {typeName:"女士凉鞋",},
        {typeName:"女士皮鞋",},
        {typeName:"女士休闲鞋",},
        {typeName:"女士雨靴",},
        {typeName:"女靴",},
        {typeName: "女士运动鞋",},
        {typeName: "其他女鞋"},]
                            },
                            {
                                typeName:"男装",
                                nextcategories:[{typeName:"男士卫衣",},
        {typeName:"男士 T 桖",},
        {typeName:"男士衬衫",},
        {typeName:"男士夹克",},
        {typeName:"男士西装",},
        {typeName:"男士棉衣",},
        {typeName:"男士裤装",},
        {typeName: "男士 POLO 衫",},
        {typeName:"男士休闲裤",},
        {typeName:"男士针织衫",},
        {typeName:"其他男装"},]
                            },
                            {
                                typeName:"男鞋",
                                nextcategories:[{typeName:"男士皮鞋", },{typeName:"男士休闲鞋", },{typeName:"男士运动鞋", },{typeName:"男士拖鞋",}, {typeName:"男士凉鞋", },{typeName:"男士雨靴",},{typeName:"男靴", },{typeName:"其他男鞋"},]
                            },
                            {
                                typeName:"内衣",
                                nextcategories:[{typeName:"家居服", },{typeName:"睡衣", },{typeName:"船袜", },{typeName:"连裤袜", },{typeName:"吊带背心",},{typeName: "塑身衣",},{typeName: "丝袜",},{typeName: "其他内衣"},]
                            },
                            {
                                typeName:"箱包手表",
                                nextcategories:[{typeName:"旅行箱",},
        {typeName:"钱包",},
        {typeName:"双肩包",},
        {typeName: "斜挎包",},
        {typeName:"皮包",},
        {typeName:"机械手表",},
        {typeName:"石英手表",},
        {typeName:"电子手表",},
        {typeName:"户外手表",},
        {typeName:"其他箱包手表"},]
                            },
                            {
                                typeName:"首饰配饰",
                                nextcategories:[{typeName:"太阳镜",},
        {typeName:"帽子",},
        {typeName: "胸针",},
        {typeName:"围巾",},
        {typeName: "手套",},
        {typeName:"项链",},
        {typeName:"项坠",},
        {typeName:"手镯",},
        {typeName: "戒指",},
       {typeName:"耳饰",},
        {typeName:"腰带",},
        {typeName:"其他首饰配饰"},]
                            },
                            {
                                typeName:"运动服饰",
                                nextcategories:[{typeName:"羽毛球鞋",},
        {typeName:"足球鞋",},
        {typeName: "篮球鞋",},
        {typeName: "跑步鞋",},
        {typeName: "休闲鞋",},
        {typeName: "泳衣",},
        {typeName: "运动 T 桖",},
        {typeName:"运动短裤",},
        {typeName: "运动背心",},
        {typeName: "篮球服",},
        {typeName: "足球服",},
        {typeName: "棒球服",},
        {typeName: "瑜伽服",},
        {typeName: "其他运动服饰"},]
                            },
                            {
                                typeName:"户外设备",
                                nextcategories:[{typeName:"帐篷",},{typeName: "露营桌椅",}, {typeName:"钓竿",},{typeName: "防晒衣",}, {typeName:"望远镜",}, {typeName:"户外休闲鞋", },{typeName:"登山鞋", },{typeName:"滑雪装备",},{typeName: "其他户外设备"},]
                            },
                            {
                                typeName:"运动器械",
                                nextcategories:[{typeName:"羽毛球拍",},{typeName: "台球杆", },{typeName:"哑铃", },{typeName:"瑜伽垫",},{typeName:"网球拍", },{typeName:"篮球",},{typeName: "筋膜枪", },{typeName:"滑板",},{typeName: "其他运动器械"},]
                            },
                        ]
                    },
                    {
                        typeName:"卡券会员",
                        subcategories:[
                            {
                                typeName:"餐饮美食",
                                nextcategories:[{typeName:"麦当劳", },{typeName:"奶茶券", },{typeName:"咖啡券",},{typeName:"肯德基", },{typeName:"必胜客", },{typeName:"火锅券", },{typeName:"外卖券", },{typeName:"其他餐饮美食"},]
                            },
                            {
                                typeName:"会员账号",
                                nextcategories:[{typeName:"视频会员",}, {typeName:"网盘会员", },{typeName:"音乐会员", },{typeName:"音频会员", },{typeName:"读书会员",}, {typeName:"话费充值", },{typeName:"游戏账号", },{typeName:"其他会员账号"},]
                            },
                            {
                                typeName:"便民服务",
                                nextcategories:[{typeName:"购物代金卡", },{typeName:"话费充值",}, {typeName:"健身卡", },{typeName:"游泳卡", },{typeName:"电影票", },{typeName:"网约车券", },{typeName:"演出门票",},{typeName: "景点门票",}, {typeName:"其他便民服务"},]
                            },
                        ]
                    },
                    {
                        typeName:"潮玩",
                        subcategories:[
                            {
                                typeName:"手办模玩",
                                nextcategories:[{typeName:"手办",},
        {typeName:"盲盒",},
        {typeName:"高达模型",},
        {typeName:"娃娃",},
        {typeName:"棋牌桌游",},
        {typeName:"吧唧",},
        {typeName:"明星小卡",},
        {typeName:"车模",},
        {typeName:"人偶公仔",},
        {typeName:"扭蛋",},
        {typeName:"痛包",},
        {typeName:"其他手办模玩"},]
                            },
                            {
                                typeName:"四坑",
                                nextcategories:[{typeName:"Cosplay", },{typeName:"汉服", },{typeName:"Lolita", },{typeName:"JK",}, {typeName:"其他二次元"},]
                            },
                            {
                                typeName:"钱币邮票",
                                nextcategories:[{typeName:"纪念币", },{typeName:"邮票", },{typeName:"其他钱币邮票"},]
                            },
                            {
                                typeName:"书画",
                                nextcategories:[{typeName:"国画", },{typeName:"素描", },{typeName:"毛笔",}, {typeName:"水彩",},{typeName:"版画",},{typeName:"印章", },{typeName:"书法", },{typeName:"其他书画"},]
                            },
                            {
                                typeName:"手工艺品",
                                nextcategories:[{typeName:"葫芦", },{typeName:"手串",}, {typeName:"紫檀",},{typeName:"刺绣",}, {typeName:"脸谱",}, {typeName:"面具",},{typeName:"其他手工艺品"},]
                            },
                            {
                                typeName:"礼品节庆",
                                nextcategories:[{typeName:"灯笼", },{typeName:"气球",},{typeName:"剪纸",}, {typeName:"中国结",},{typeName: "灯带",},{typeName: "其他礼品节庆"},]
                            },
                        ]
                    },
                    {
                        typeName:"美妆个护",
                        subcategories:[
                            {
                                typeName:"彩妆",
                                nextcategories:[{typeName:"口红",},
        {typeName:"粉底",},
        {typeName:"高光",},
        {typeName: "眼影",},
        {typeName:"腮红",},
        {typeName:"遮瑕",},
        {typeName:"粉饼",},
        {typeName:"气垫",},
        {typeName:"散粉",},
        {typeName:"卸妆油",},
        {typeName:"假睫毛",},
        {typeName:"唇釉",},
        {typeName:"化妆刷",},
        {typeName:"其他彩妆"},]
                            },
                            {
                                typeName:"香水",
                                nextcategories:[{typeName:"男士香水", },{typeName:"女士香水", },{typeName:"中性香水", },{typeName:"其他香水"},]
                            },
                            {
                                typeName:"护肤",
                                nextcategories:[{typeName:"面膜",},
       {typeName: "牙膏",},
        {typeName:"身体乳",},
        {typeName:"面霜",},
        {typeName:"水乳",},
        {typeName: "精华",},
        {typeName:"化妆水",},
        {typeName: "洗面奶",},
        {typeName:"眼霜",},
        {typeName:"防晒衣",},
        {typeName: "唇膏",},
        {typeName: "其他护肤"},]
                            },
                        ]
                    },
                    {
                        typeName:"食品",
                        subcategories:[
                            {
                                typeName:"休闲食品",
                                nextcategories:[{typeName:"饼干",},
        {typeName:"蛋糕",},
        {typeName: "面包",},
        {typeName:"卤味",},
        {typeName:"坚果",},
        {typeName:"糖巧克力",},
        {typeName:"肉干",},
        {typeName: "干果",},
        {typeName:"膨化食品",},
        {typeName:"方便食品",},
       {typeName:"其他休闲食品"},]
                            },
                            {
                                typeName:"饮料冲剂",
                                nextcategories:[{typeName:"牛奶", },{typeName:"咖啡", },{typeName:"功能饮料", },{typeName:"碳酸饮料",},{typeName:"豆奶豆浆",}, {typeName:"麦片",}, {typeName:"健身冲剂", },{typeName:"其他饮料冲剂"},]
                            },
                            {
                                typeName:"茶",
                                nextcategories:[{typeName:"普洱茶", },{typeName:"花茶",},{typeName: "乌龙茶",},{typeName:"红茶",},{typeName:"绿茶", },{typeName:"白茶",},{typeName: "其他茶"},]
                            },
                            {
                                typeName:"水果",
                                nextcategories:[{typeName:"水果"},]
                            },
                            {
                                typeName:"酒",
                                nextcategories:[{typeName:"啤酒",},{typeName: "葡萄酒",},{typeName: "白酒",}, {typeName:"果酒", },{typeName:"洋酒",},{typeName: "鸡尾酒", },{typeName:"其他酒"},]
                            },
                        ]
                    },
                    {
                        typeName:"学习资料",
                        subcategories:[
                            {
                                typeName:"图书期刊",
                                nextcategories:[{typeName:"绘本", },{typeName:"小说", },{typeName:"漫画",}, {typeName:"报纸",}, {typeName:"课外读物", },{typeName:"其他图书期刊"},]
                            },
                            {
                                typeName:"专业书",
                                nextcategories:[{typeName:"宇航学院",},
        {typeName:"机电学院",},
        {typeName: "机械与车辆学院",},
        {typeName:"北理鲍曼学院",},
        {typeName: "光电学院",},
        {typeName: "信息与电子学院",},
        {typeName: "集成电路与电子学院",},
        {typeName:"自动化学院",},
        {typeName: "网络空间安全学院",},
        {typeName: "材料学院",},
       {typeName:"化学与化工学院",},
       {typeName: "生命学院",},
       {typeName: "医学技术学院",},
       {typeName: "数学与统计学院",},
        {typeName:"物理学院",},
       {typeName:"管理学院",},
        {typeName:"经济学院",},
        {typeName:"教育学院",},
        {typeName: "外国语学院",},
        {typeName:"设计与艺术学院"},]
                            },
                            {
                                typeName:"考试",
                                nextcategories:[{typeName:"期末考试",}, {typeName:"教师资格证",}, {typeName:"公务员考试",},{typeName:"英语四六级", },{typeName:"托福/雅思",}, {typeName:"其他考试"},]
                            },
                        ]
                    },
                ]
            }
        },
        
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
    #showAvator{
        width:100px;
        height: 100px;
        object-fit: cover;
    }
    #backToHomeButton{
        width:100px;
        height:50px;
        line-height:50px;
        float: left;
        background-color: #fbe74f;
        border-radius: 25px;
        border: none;
        font-size: 15px;
        position: absolute;
        
    }
    #addPicture{
        width:1200px;
        height:300px;
        background-color:white;
        border-radius: 25px;
    }
    #addPictureButton{
        width: 250px;
        height: 250px;
        border-radius: 25px;
        margin: 25px;
        font-size: 100px;
        background-color: #f6f6f6;
        border:none;
        float: left;
    }
    #showAvator{
        width: 250px;
        height: 250px;
        border-radius: 25px;
        object-fit: cover;
        float: left;
        margin-top: 25px;
        margin-left: 25px;
    }
    #addSelectLabel{
        width:1200px;
        height:50px;
        margin:0 auto;
        line-height:50px;
        font-size:30px;
    }
    #indexSelect{
        width: 1200px;
        background-color: #ffffff;
        border-radius: 25px;
    }
    #select1{
        display: inline-block;
    }
    #select2{
       display: inline-block;
    }
    .selectLabel{
        cursor:pointer;
        width:75px;
        height:100px;
        margin:15px;
        line-height:50px

    }
    .span{
        font-size:30px;
    }
    #title{
        width:1200px;
        height:50px;
        font-size:20px;
        line-height:50px;
        margin-left: 20px;
    }
    #titleInput{
        width:200px;
        height:30px;
        margin:10px;
        border-radius: 15px;
        background-color: #f6f6f6;
        border-width: 2px;
    }
    #detail{
        width:1200px;
        height:50px;
        font-size:20px;
        line-height:50px;
        margin-left: 20px;
    }
    #detailInput{
        width:200px;
        height:30px;
        margin:10px;
        border-radius: 15px;
        background-color: #f6f6f6;
        border-width: 2px;
    }
    #fineness{
        width:1200px;
        height:50px;
        font-size:20px;
        line-height:50px;
        margin-left: 20px;
    }
    #finenessSelect{
        width:200px;
        height:30px;
        margin:10px;
        border-radius: 15px;
        background-color: #f6f6f6;
        border-width: 2px;
    }
    #brand{
        width:1200px;
        height:50px;
        font-size:20px;
        line-height:50px;
        margin-left: 20px;
    }
    #brandInput{
        width:200px;
        height:30px;
        margin:10px;
        border-radius: 15px;
        background-color: #f6f6f6;
        border-width: 2px;
    }
    #model{
        width:1200px;
        height:50px;
        font-size:20px;
        line-height:50px;
        margin-left: 20px;
    }
    #modelInput{
        width:200px;
        height:30px;
        margin:10px;
        border-radius: 15px;
        background-color: #f6f6f6;
        border-width: 2px;
    }
    #price{
        width:1200px;
        height:50px;
        font-size:20px;
        line-height:50px;
        margin-left: 20px;
    }
    #priceInput{
        width:200px;
        height:30px;
        margin:10px;
        border-radius: 15px;
        background-color: #f6f6f6;
        border-width: 2px;
    }
    #location{
        width:1200px;
        height:50px;
        font-size:20px;
        line-height:50px;
        margin-left: 20px;
    }
    #submitButton{
        width:200px;
        height:50px;
        font-size:20px;
        line-height:50px;
        margin:0 500px;
        background-color: #fbe74f;
        border-radius: 25px;
        border:none;
    }
    #locationSelect{
        width:200px;
        height:30px;
        margin:10px;
        border-radius: 15px;
        background-color: #f6f6f6;
        border-width: 2px;
    }
    #finenessSelect{
        width:200px;
        height:30px;
        margin:10px;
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
    #informationForm{
        margin-top: 20px;
        background-color: white;
        border-radius: 25px
    }
</style>