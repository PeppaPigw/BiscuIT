RESTFUL 地址：/business/message/

request 格式：

response 格式：

### 发送消息

消息的发送者，肯定是当前的用户

RESTFUL 地址：/business/message/save

```java
@RequestMapping(value = "/save", method = RequestMethod.POST)
public ResponseVo save(@Valid @RequestBody MessageSaveForm form) {
    form.setFromId(hostHolder.getUserId());
    messageService.save(form);
    return ResponseVo.success();
}
```

request 格式：

**id不能传**

```java
@Data
public class MessageSaveForm {

    /**
     * id
     */
    private Long id;

    /**
     * 发出者id
     */
    private Long fromId;

    /**
     * 接收者id
     */
    @NotNull(message = "【接收者id】不能为空")
    private Long toId;

    /**
     * 商品id
     */
    @NotNull(message = "【商品id】不能为空")
    private Long productId;

    /**
     * 聊天id
     */
    @NotNull(message = "【聊天id】不能为空")
    private Long conversationId;

    /**
     * 内容
     */
    @NotBlank(message = "【内容】不能为空")
    private String content;

    /**
     * 消息类型|枚举[MessageTypeEnum]
     */
    @NotNull(message = "【消息类型】不能为空")
    private Integer type;

    /**
     * 是否已读，0-未读，1-已读
     */
    @NotNull(message = "【是否已读，0-未读，1-已读】不能为空")
    private Integer isRead;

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

### 获取聊天室里所有的消息

不采用 websocket，而是**前端轮询此接口，以显示新的消息**

RESTFUL 地址：/business/message/query-list

```java
@RequestMapping(value = "/query-list", method = RequestMethod.GET)
public ResponseVo<PageVo<MessageQueryVo>> queryList(@Valid MessageQueryForm form) {
    form.setUserRole(hostHolder.getUser().getUserRole());
    PageVo<MessageQueryVo> vo = messageService.queryList(form);
    return ResponseVo.success(vo);
}
```

request 格式：

**普通用户的 conversationId 必须不为空；管理员调用该接口时可以为空**

```java
@EqualsAndHashCode(callSuper = true)
@Data
public class MessageQueryForm extends PageForm {

    /**
     * 聊天id
     */
    private Long conversationId;

    /**
     * 用户角色
     */
    private Integer userRole;
}
```

response 格式：

```java
@Data
public class MessageQueryVo {

    /**
     * id
     */
    @JsonSerialize(using= ToStringSerializer.class)
    private Long id;

    /**
     * 发出者id
     */
    @JsonSerialize(using= ToStringSerializer.class)
    private Long fromId;

    /**
     * 接收者id
     */
    @JsonSerialize(using= ToStringSerializer.class)
    private Long toId;

    /**
     * 商品id
     */
    @JsonSerialize(using= ToStringSerializer.class)
    private Long productId;

    /**
     * 聊天id
     */
    @JsonSerialize(using= ToStringSerializer.class)
    private Long conversationId;

    /**
     * 内容
     */
    private String content;

    /**
     * 消息类型|枚举[MessageTypeEnum]
     */
    private Integer type;

    /**
     * 是否已读，0-未读，1-已读
     */
    private Integer isRead;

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

### 阅读conversationId下所有ToId=自己的消息

```java
@RequestMapping(value = "/read/{conversation_id}", method = RequestMethod.POST)
public ResponseVo read(@PathVariable("conversation_id") Long conversationId) {
    messageService.read(conversationId, hostHolder.getUserId());
    return ResponseVo.success();
}
```

### 发送图片

```java
@RequestMapping(value = "/save-picture", method = RequestMethod.POST)
public ResponseVo savePicture(@Valid @RequestBody MessageSavePictureForm form) {
    if (ObjUtil.isNull(form.getId())) { // 发送新消息时，才会自动设置 fromId
        form.setFromId(hostHolder.getUserId());
    }
    messageService.savePicture(form);
    return ResponseVo.success();
}
```

request：

方式参照 user 的上传头像，这里注意除了 file 外，你还要传其它几个字段

```java
@Data
public class MessageSavePictureForm {

    /**
     * id
     */
    private Long id;

    /**
     * 发出者id
     */
    private Long fromId;

    /**
     * 接收者id
     */
    @NotNull(message = "【接收者id】不能为空")
    private Long toId;

    /**
     * 商品id
     */
    @NotNull(message = "【商品id】不能为空")
    private Long productId;

    /**
     * 聊天id
     */
    @NotNull(message = "【聊天id】不能为空")
    private Long conversationId;

    /**
     * 内容
     */
    @NotBlank(message = "【内容】不能为空")
    private MultipartFile file;

    /**
     * 消息类型|枚举[MessageTypeEnum]
     */
    @NotNull(message = "【消息类型】不能为空")
    private Integer type;

    /**
     * 是否已读，0-未读，1-已读
     */
    @NotNull(message = "【是否已读，0-未读，1-已读】不能为空")
    private Integer isRead;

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

response：无
