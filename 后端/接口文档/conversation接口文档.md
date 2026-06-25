RESTFUL 地址：/business/conversation/

request 格式：

response 格式：

### 创建对话

只能买家在购买商品页面与卖家创建对话，因此buyer是当前用户

RESTFUL 地址：/business/conversation/save

```java
@RequestMapping(value = "/save", method = RequestMethod.POST)
public ResponseVo save(@Valid @RequestBody ConversationSaveForm form) {
    form.setBuyerId(hostHolder.getUserId());
    conversationService.save(form);
    return ResponseVo.success();
}
```

request 格式：

**不能传id**

```java
@Data
public class ConversationSaveForm {

    /**
     * id
     */
    private Long id;

    /**
     * 卖家id
     */
    @NotNull(message = "【卖家id】不能为空")
    private Long sellerId;

    /**
     * 买家id
     */
    private Long buyerId;

    /**
     * 商品id
     */
    @NotNull(message = "【商品id】不能为空")
    private Long productId;

    /**
     * 商品图片
     */
    @NotBlank(message = "【商品图片】不能为空")
    private String productPicture;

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

### 获取用户的聊天列表

支持分页

RESTFUL 地址：/business/conversation/query-list

```java
@RequestMapping(value = "/query-list", method = RequestMethod.GET)
public ResponseVo<PageVo<ConversationQueryVo>> queryList(@Valid ConversationQueryForm form) {
    form.setUserId(hostHolder.getUserId());
    form.setUserRole(hostHolder.getUser().getUserRole());
    PageVo<ConversationQueryVo> vo = conversationService.queryList(form);
    return ResponseVo.success(vo);
}
```

request 格式：

```java
@EqualsAndHashCode(callSuper = true)
@Data
public class ConversationQueryForm extends PageForm {

    /**
     * 用户id
     */
    private Long userId;

    /**
     * 用户角色
     */
    private Integer userRole;
}
```

response 格式：

每一个元素：

```java
@Data
public class ConversationQueryVo {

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
     * 买家id
     */
    @JsonSerialize(using= ToStringSerializer.class)
    private Long buyerId;

    /**
     * 商品id
     */
    @JsonSerialize(using= ToStringSerializer.class)
    private Long productId;

    /**
     * 商品图片
     */
    private String productPicture;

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

    // ----------------------------------- user  -----------------------------------

    /**
     * 最后一条消息
     */
    private String lastMessage;

    /**
     * 最后一条消息时间
     */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss",timezone = "GMT+8")
    private Date lastMessageTime;

    /**
     * 聊天对象名称
     */
    private String chatterName;

    /**
     * 聊天对象头像
     */
    private String chatterAvatar;

    /**
     * 未读消息数量
     */
    private Integer unreadCount;

}
```