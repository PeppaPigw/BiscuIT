RESTFUL 地址：/business/preference/

request 格式：

response 格式：

### 修改偏好值

RESTFUL 地址：/business/preference/modify

```java
@RequestMapping(value = "/modify", method = RequestMethod.POST)
public ResponseVo modify(@Valid @RequestBody PreferenceModifyForm form) {
    form.setUserId(hostHolder.getUser().getId());
    preferenceService.modify(form);
    return ResponseVo.success();
}
```

request 格式：

```java
@Data
public class PreferenceModifyForm {

    /**
     * 用户id
     */
    private Long userId;

    /**
     * 标签名
     */
    @NotNull(message = "【标签名】不能为空")
    private String categoryName;

    /**
     * 修改的值
     */
    @NotNull(message = "【修改的值】不能为空")
    private Integer modifyNumber;
}
```

response 格式：无