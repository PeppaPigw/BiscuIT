RESTFUL 地址：/business/product/

request 格式：

response 格式：

### 添加商品

不传id

不传图片，新建商品时不能添加图片

RESTFUL 地址：/business/product/add

```java
@RequestMapping(value = "/add", method = RequestMethod.POST)
public ResponseVo<Product> add(@Valid @RequestBody ProductAddForm form) {
    form.setSellerId(hostHolder.getUser().getId());
    Product product = productService.add(form);
    return ResponseVo.success(product);
}
```

request 格式：

```java
@Data
public class ProductAddForm {

    // 没有id，必定会插入

    /**
     * 卖家id
     */
    private Long sellerId;

    /**
     * 标签名
     */
    @NotBlank(message = "【标签名】不能为空")
    private String categoryName;

    /**
     * 标题
     */
    @NotBlank(message = "【标题】不能为空")
    private String title;

    /**
     * 商品详情
     */
    @NotBlank(message = "【商品详情】不能为空")
    private String detail;

    // 没有图片字段

    /**
     * 成色|枚举[ProductFinenessEnum]
     */
    private Integer fineness;

    /**
     * 品牌
     */
    private String brand;

    /**
     * 型号
     */
    private String model;

    /**
     * 价格
     */
    @NotNull(message = "【价格】不能为空")
    private BigDecimal price;

    /**
     * 地点|枚举[ProductLocationEnum]
     */
    @NotNull(message = "【地点】不能为空")
    private Integer location;

    /**
     * 状态|枚举[ProductStatusEnum]
     */
    private Integer status; // 默认为正常，因此不必要

    /**
     * 新增时间
     */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss",timezone = "GMT+8")
    private Date createTime;

    /**
     * 修改时间
     */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss",timezone = "GMT+8")
    private Date updateTime;

}
```

response 格式：

```java
@Data
@Document(indexName = "product")
public class Product {

    /**
     * id
     */
    @Id
    @Field(name = "id", type = FieldType.Long)
    private Long id;

    /**
     * 卖家id
     */
    @Field(name = "sellerId", type = FieldType.Long)
    private Long sellerId;

    /**
     * 标签名
     */
    @Field(name = "categoryName", type = FieldType.Text, analyzer = "ik_max_word", searchAnalyzer = "ik_smart")
    private String categoryName;

    /**
     * 标题
     */
    @Field(name = "title", type = FieldType.Text, analyzer = "ik_max_word", searchAnalyzer = "ik_smart")
    private String title;

    /**
     * 商品详情
     */
    @Field(name = "detail", type = FieldType.Text, analyzer = "ik_max_word", searchAnalyzer = "ik_smart")
    private String detail;

    /**
     * 图片
     */
    @Field(name = "picture", type = FieldType.Keyword)
    private String picture;

    /**
     * 成色|枚举[ProductFinenessEnum]
     */
    @Field(name = "fineness", type = FieldType.Integer)
    private Integer fineness;

    /**
     * 品牌
     */
    @Field(name = "brand", type = FieldType.Keyword)
    private String brand;

    /**
     * 型号
     */
    @Field(name = "model", type = FieldType.Keyword)
    private String model;

    /**
     * 价格
     */
    @Field(name = "price", type = FieldType.Keyword)
    private BigDecimal price;

    /**
     * 地点|枚举[ProductLocationEnum]
     */
    @Field(name = "location", type = FieldType.Integer)
    private Integer location;

    /**
     * 状态|枚举[ProductStatusEnum]
     */
    @Field(name = "status", type = FieldType.Integer)
    private Integer status;

    /**
     * 新增时间
     */
    @Field(name = "createTime", type = FieldType.Date, format = DateFormat.date_hour_minute_second)
    private Date createTime;

    /**
     * 修改时间
     */
    @Field(name = "updateTime", type = FieldType.Date, format = DateFormat.date_hour_minute_second)
    private Date updateTime;

}
```

### 修改商品

必须传id

不传图片，修改商品时不能添加图片，传图片的接口单独提出去了

RESTFUL 地址：/business/product/modify

```java
@RequestMapping(value = "/modify", method = RequestMethod.POST)
public ResponseVo modify(@Valid @RequestBody ProductModifyForm form) {
    form.setSellerId(hostHolder.getUser().getId());
    productService.modify(form);
    return ResponseVo.success();
}
```

request 格式：

除了商品id外都可以为空，为空的字段不会写入数据库

```java
@Data
public class ProductModifyForm {

    /**
     * id
     */
    @NotNull(message = "【id】不能为空")
    private Long id;

    /**
     * 卖家id
     */
    private Long sellerId;

    /**
     * 标签名
     */
    private String categoryName;

    /**
     * 标题
     */
    private String title;

    /**
     * 商品详情
     */
    private String detail;

    // 没有图片字段

    /**
     * 成色|枚举[ProductFinenessEnum]
     */
    private Integer fineness;

    /**
     * 品牌
     */
    private String brand;

    /**
     * 型号
     */
    private String model;

    /**
     * 价格
     */
    private BigDecimal price;

    /**
     * 地点|枚举[ProductLocationEnum]
     */
    private Integer location;

    /**
     * 状态|枚举[ProductStatusEnum]
     */
    private Integer status;

    /**
     * 新增时间
     */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss",timezone = "GMT+8")
    private Date createTime;

    /**
     * 修改时间
     */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss",timezone = "GMT+8")
    private Date updateTime;

}
```

response 格式：无

### 新增商品图片

RESTFUL 地址：/business/product/add-picture/{product_id}

```java
@RequestMapping(value = "/add-picture/{product_id}", method = RequestMethod.POST)
public ResponseVo addPicture(@PathVariable("product_id") Long productId, MultipartFile file) {
    productService.addPicture(productId, file);
    return ResponseVo.success();
}
```

request 格式：MultipartFile file，处理方式见 user 文档的上传用户头像

response 格式：无

### 修改商品图片

RESTFUL 地址：/business/product/modify-picture/{product_id}

```java
@RequestMapping(value = "/modify-picture/{product_id}", method = RequestMethod.POST)
public ResponseVo addPicture(@PathVariable("product_id") Long productId, MultipartFile file, Integer index) {
    productService.modifyPicture(productId, file, index);
    return ResponseVo.success();
}
```

request 格式：MultipartFile file，处理方式见 user 文档的上传用户头像；index 为需要被修改的图片的索引

**如果 MultipartFile file 为空，则删除 index 位置的图片**。

response 格式：无

### 推荐商品

RESTFUL 地址：/business/product/recommend

```java
@RequestMapping(value = "/recommend", method = RequestMethod.GET)
public ResponseVo<PageVo<ProductRecommendVo>> recommend(@Valid ProductRecommendForm form) {
    form.setUserId(hostHolder.getUserId());
    PageVo<ProductRecommendVo> vo = productService.recommend(form);
    return ResponseVo.success(vo);
}
```

request 格式：

```java
@EqualsAndHashCode(callSuper = true)
@Data
public class ProductRecommendForm extends PageForm {

    /**
     * 用户id
     */
    private Long userId;
}
```

```java
@Data
public class PageForm {
    /**
     * 查询页码
     */
    @NotNull(message = "【查询页码】不能为空")
    private Integer pageNum; // 不能使用 int，int 有默认值 0，而 Integer 的默认值是 null，int 会“蒙混过关”

    /**
     * 每页条数
     */
    @NotNull(message = "【每页条数】不能为空")
    @Max(value = 100, message = "【每页条数】不能超过上限100")
    private Integer pageSize;
}
```

response 格式：

分页列表的每一个元素：

```java
@Data
public class ProductRecommendVo {

    /**
     * id
     */
    @JsonSerialize(using= ToStringSerializer.class)
    private Long id;

    /**
     * 卖家id
     */
    @JsonSerialize(using= ToStringSerializer.class)
    private Long sellerId;

    /**
     * 标签名
     */
    private String categoryName;

    /**
     * 标题
     */
    private String title;

    /**
     * 商品详情
     */
    private String detail;

    /**
     * 图片，从jsonString转为List<String>
     */
    private List<String> pictures;

    /**
     * 成色|枚举[ProductFinenessEnum]
     */
    private Integer fineness;

    /**
     * 品牌
     */
    private String brand;

    /**
     * 型号
     */
    private String model;

    /**
     * 价格
     */
    private BigDecimal price;

    /**
     * 地点|枚举[ProductLocationEnum]
     */
    private Integer location;

    /**
     * 状态|枚举[ProductStatusEnum]
     */
    private Integer status;

    /**
     * 新增时间
     */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss",timezone = "GMT+8")
    private Date createTime;

    /**
     * 修改时间
     */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss",timezone = "GMT+8")
    private Date updateTime;

    /**
     * 用户对该商品标签的偏好值
     */
    private Integer preferenceNumber;

    /**
     * 用户昵称
     */
    private String sellerName;

    /**
     * 用户头像
     */
    private String sellerAvatar;

    /**
     * 用户简介
     */
    private String sellerProfile;

    /**
     * 用户签名
     */
    private String sellerSignature;

    /**
     * 用户经验值
     */
    private Long sellerExperience;

    /**
     * 用户等级
     */
    private Integer sellerLevel;

    /**
     * 用户角色|枚举[UserRoleEnum]
     */
    private Integer sellerRole;
}
```

### 商品详情

RESTFUL 地址：/business/product/detail/{product_id}

```java
@RequestMapping(value = "/detail/{product_id}", method = RequestMethod.GET)
public ResponseVo<ProductDetailVo> detail(@PathVariable("product_id") Long productId) {
    ProductDetailVo vo = productService.detail(productId);
    return ResponseVo.success(vo);
}
```

request 格式：{product_id}

response 格式：

```java
@Data
public class ProductDetailVo {

    /**
     * id
     */
    @JsonSerialize(using= ToStringSerializer.class)
    private Long id;

    /**
     * 卖家id
     */
    @JsonSerialize(using= ToStringSerializer.class)
    private Long sellerId;

    /**
     * 标签名
     */
    private String categoryName;

    /**
     * 标题
     */
    private String title;

    /**
     * 商品详情
     */
    private String detail;

    /**
     * 图片，从jsonString转为List<String>
     */
    private List<String> pictures;

    /**
     * 成色|枚举[ProductFinenessEnum]
     */
    private Integer fineness;

    /**
     * 品牌
     */
    private String brand;

    /**
     * 型号
     */
    private String model;

    /**
     * 价格
     */
    private BigDecimal price;

    /**
     * 地点|枚举[ProductLocationEnum]
     */
    private Integer location;

    /**
     * 状态|枚举[ProductStatusEnum]
     */
    private Integer status;

    /**
     * 新增时间
     */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss",timezone = "GMT+8")
    private Date createTime;

    /**
     * 修改时间
     */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss",timezone = "GMT+8")
    private Date updateTime;

    /**
     * 用户昵称
     */
    private String sellerName;

    /**
     * 用户头像
     */
    private String sellerAvatar;

    /**
     * 用户简介
     */
    private String sellerProfile;

    /**
     * 用户签名
     */
    private String sellerSignature;

    /**
     * 用户经验值
     */
    private Long sellerExperience;

    /**
     * 用户等级
     */
    private Integer sellerLevel;

    /**
     * 用户角色|枚举[UserRoleEnum]
     */
    private Integer sellerRole;
}
```

### 搜索商品

RESTFUL 地址：/business/product/search

```java
@RequestMapping(value = "/search", method = RequestMethod.GET)
public ResponseVo<PageVo<ProductSearchVo>> search(@Valid ProductSearchForm form) {
    PageVo<ProductSearchVo> vo = productService.search(form);
    return ResponseVo.success(vo);
}
```

request 格式：

```java
@EqualsAndHashCode(callSuper = true)
@Data
public class ProductSearchForm extends PageForm {

    /**
     * 搜索内容
     */
    @NotBlank(message = "【搜索内容】不能为空")
    private String content;

    /**
     * 排序的方式，[ProductSearchSortEnum]
     */
    @NotNull(message = "【排序的方式】不能为空")
    private Integer productSearchSort;

    /**
     * 价格最小值
     */
    private BigDecimal priceMin;

    /**
     * 价格最大值
     */
    private BigDecimal priceMax;

    /**
     * 位置
     */
    private Integer location;
}
```

```java
@Data
public class PageForm {
    /**
     * 查询页码
     */
    @NotNull(message = "【查询页码】不能为空")
    private Integer pageNum; // 不能使用 int，int 有默认值 0，而 Integer 的默认值是 null，int 会“蒙混过关”

    /**
     * 每页条数
     */
    @NotNull(message = "【每页条数】不能为空")
    @Max(value = 100, message = "【每页条数】不能超过上限100")
    private Integer pageSize;
}
```

response 格式：

该页的每一个元素：

```java
@Data
public class ProductSearchVo {

    /**
     * id
     */
    @JsonSerialize(using= ToStringSerializer.class)
    private Long id;

    /**
     * 卖家id
     */
    @JsonSerialize(using= ToStringSerializer.class)
    private Long sellerId;

    /**
     * 标签名
     */
    private String categoryName;

    /**
     * 标题
     */
    private String title;

    /**
     * 商品详情
     */
    private String detail;

    /**
     * 图片，从jsonString转为List<String>
     */
    private List<String> pictures;

    /**
     * 成色|枚举[ProductFinenessEnum]
     */
    private Integer fineness;

    /**
     * 品牌
     */
    private String brand;

    /**
     * 型号
     */
    private String model;

    /**
     * 价格
     */
    private BigDecimal price;

    /**
     * 地点|枚举[ProductLocationEnum]
     */
    private Integer location;

    /**
     * 状态|枚举[ProductStatusEnum]
     */
    private Integer status;

    /**
     * 新增时间
     */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss",timezone = "GMT+8")
    private Date createTime;

    /**
     * 修改时间
     */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss",timezone = "GMT+8")
    private Date updateTime;

    /**
     * 用户昵称
     */
    private String sellerName;

    /**
     * 用户头像
     */
    private String sellerAvatar;

    /**
     * 用户简介
     */
    private String sellerProfile;

    /**
     * 用户签名
     */
    private String sellerSignature;

    /**
     * 用户经验值
     */
    private Long sellerExperience;

    /**
     * 用户等级
     */
    private Integer sellerLevel;

    /**
     * 用户角色|枚举[UserRoleEnum]
     */
    private Integer sellerRole;
}
```

### 完成订单

```java
@RequestMapping(value = "/finish-order", method = RequestMethod.POST)
public ResponseVo finishOrder(@Valid @RequestBody ProductFinishOrderForm form) {
    productService.finishOrder(form);
    return ResponseVo.success();
}
```

请求：

```java
@Data
public class ProductFinishOrderForm {

    /**
     * 商品id
     */
    @NotNull(message = "【商品id】不能为空")
    private Long productId;

    /**
     * 卖家id
     */
    @NotNull(message = "【卖家id】不能为空")
    private Long sellerId;

    /**
     * 买家Id
     */
    @NotNull(message = "【买家Id】不能为空")
    private Long buyerId;

}
```

响应：无

### 我的商品

```java
@RequestMapping(value = "/my-product", method = RequestMethod.GET)
public ResponseVo<List<Product>> myProduct() {
    List<Product> vo = productService.myProduct(hostHolder.getUserId());
    return ResponseVo.success(vo);
}
```

```java
@Data
@Document(indexName = "product")
public class Product {

    /**
     * id
     */
    @Id
    @Field(name = "id", type = FieldType.Long)
    private Long id;

    /**
     * 卖家id
     */
    @Field(name = "sellerId", type = FieldType.Long)
    private Long sellerId;

    /**
     * 标签名
     */
    @Field(name = "categoryName", type = FieldType.Text, analyzer = "ik_max_word", searchAnalyzer = "ik_smart")
//    @Field(name = "categoryName", type = FieldType.Text)
    private String categoryName;

    /**
     * 标题
     */
    @Field(name = "title", type = FieldType.Text, analyzer = "ik_max_word", searchAnalyzer = "ik_smart")
//    @Field(name = "title", type = FieldType.Text)
    private String title;

    /**
     * 商品详情
     */
    @Field(name = "detail", type = FieldType.Text, analyzer = "ik_max_word", searchAnalyzer = "ik_smart")
//    @Field(name = "detail", type = FieldType.Text)
    private String detail;

    /**
     * 图片
     */
    @Field(name = "picture", type = FieldType.Keyword)
    private String picture;

    /**
     * 成色|枚举[ProductFinenessEnum]
     */
    @Field(name = "fineness", type = FieldType.Integer)
    private Integer fineness;

    /**
     * 品牌
     */
    @Field(name = "brand", type = FieldType.Keyword)
    private String brand;

    /**
     * 型号
     */
    @Field(name = "model", type = FieldType.Keyword)
    private String model;

    /**
     * 价格
     */
    @Field(name = "price", type = FieldType.Keyword)
    private BigDecimal price;

    /**
     * 地点|枚举[ProductLocationEnum]
     */
    @Field(name = "location", type = FieldType.Integer)
    private Integer location;

    /**
     * 状态|枚举[ProductStatusEnum]
     */
    @Field(name = "status", type = FieldType.Integer)
    private Integer status;

    /**
     * 新增时间
     */
    @Field(name = "createTime", type = FieldType.Date, format = DateFormat.date_hour_minute_second)
    private Date createTime;

    /**
     * 修改时间
     */
    @Field(name = "updateTime", type = FieldType.Date, format = DateFormat.date_hour_minute_second)
    private Date updateTime;

}
```
