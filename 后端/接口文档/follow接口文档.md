RESTFUL 地址：/business/follow/

request 格式：

response 格式：

### 关注

RESTFUL 地址：/business/follow/follow/{toId}

```java
@RequestMapping(value = "/follow/{toId}", method = RequestMethod.POST)
public ResponseVo follow(@PathVariable Long toId) {
    followService.follow(hostHolder.getUserId(), toId);
    return ResponseVo.success();
}
```

request 格式：{toId}，**使用路径变量**

response 格式：无，success=true即为成功

### 获取粉丝数

RESTFUL 地址：/business/follow/count-follower

```java
@RequestMapping(value = "/count-follower", method = RequestMethod.GET)
public ResponseVo<Integer> countFollower() {
    Integer countFollower = followService.countFollower(hostHolder.getUserId());
    return ResponseVo.success(countFollower);
}
```

request 格式：无

response 格式：粉丝数

### 获取自己的关注数

RESTFUL 地址：/business/follow/count-followee

```java
@RequestMapping(value = "/count-followee", method = RequestMethod.GET)
public ResponseVo<Integer> countFollowee() {
    Integer countFollowee = followService.countFollowee(hostHolder.getUserId());
    return ResponseVo.success(countFollowee);
}
```

request 格式：无

response 格式：自己的关注数

### 取消关注

RESTFUL 地址：/business/follow/cancel-follow/{toId}

```java
@RequestMapping(value = "/cancel-follow/{toId}", method = RequestMethod.DELETE)
public ResponseVo cancelFollow(@PathVariable Long toId) {
    followService.cancelFollow(hostHolder.getUserId(), toId);
    return ResponseVo.success();
}
```

request 格式：{toId}

response 格式：无

### 获取自己关注的用户详情列表

**支持分页**

RESTFUL 地址：/business/follow/followees

```java
@RequestMapping(value = "/followees", method = RequestMethod.GET)
public ResponseVo<PageVo<User>> followees(@Valid FollowFolloweesForm form) {
    form.setFromId(hostHolder.getUserId());
    PageVo<User> vo = followService.followees(form);
    return ResponseVo.success(vo);
}
```

request 格式：

```java
@EqualsAndHashCode(callSuper = true)
@Data
public class FollowFolloweesForm extends PageForm {

    /**
     * 用户id
     */
    private Long fromId;
}
```

```java
/**
 * 作为所有需要分页的 form 请求的父类，统一提供 pageNum 和 pageSize
 */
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

返回的 PageVo 对象，PageVo.list 即为分页后的数据，比如你 pageNum = 1, pageSize = 10，那么就返回第 1~10 条记录
