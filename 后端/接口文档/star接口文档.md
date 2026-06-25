RESTFUL 地址：/business/star/

request 格式：

response 格式：

### 收藏

RESTFUL 地址：/business/star/star/{product_id}

```java
@RequestMapping(value = "/star/{product_id}", method = RequestMethod.POST)
public ResponseVo star(@PathVariable("product_id") Long productId) {
    starService.star(hostHolder.getUserId(), productId);
    return ResponseVo.success();
}
```

request 格式：{product_id}

response 格式：无

### 收藏数

RESTFUL 地址：/business/star/count-star

```java
@RequestMapping(value = "/count-star", method = RequestMethod.GET)
public ResponseVo<Integer> countStar() {
    Integer countStar = starService.countStar(hostHolder.getUserId());
    return ResponseVo.success(countStar);
}
```

request 格式：无

response 格式：返回 Integer

### 取消收藏

RESTFUL 地址：/business/star/cancel-star/{product_id}

```java
@RequestMapping(value = "/cancel-star/{product_id}", method = RequestMethod.DELETE)
public ResponseVo cancelStar(@PathVariable("product_id") Long productId) {
    starService.cancelStar(hostHolder.getUserId(), productId);
    return ResponseVo.success();
}
```

request 格式：{product_id}

response 格式：无

### 获取收藏商品列表

支持分页

RESTFUL 地址：/business/star/stars

```java
@RequestMapping(value = "/stars", method = RequestMethod.GET)
public ResponseVo<PageVo<Product>> stars(@Valid StarStarsForm form) {
    form.setUserId(hostHolder.getUserId());
    PageVo<Product> vo = starService.stars(form);
    return ResponseVo.success(vo);
}
```

request 格式：

再带上 PageForm

```java
@EqualsAndHashCode(callSuper = true)
@Data
public class StarStarsForm extends PageForm {

    /**
     * 用户id
     */
    private Long userId;
}
```

response 格式：ResponseVo.data.list 是分页后的 List\<Product>