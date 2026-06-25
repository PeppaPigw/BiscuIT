RESTFUL 地址：/user/user/

request 格式：

response 格式：

### 注册

RESTFUL 地址：/user/user/register

```java
@RequestMapping(value = "/register", method = RequestMethod.POST)
public ResponseVo<UserRegisterVo> register(@Valid @RequestBody UserRegisterForm form) {
    UserRegisterVo vo = userService.register(form);
    return ResponseVo.success(vo);
}
```

request 格式：

```java
@Data
public class UserRegisterForm {

    /**
     * 账号
     */
    @NotBlank(message = "【账号】不能为空")
    private String userAccount;

    /**
     * 密码
     */
    @NotBlank(message = "【密码】不能为空")
    private String userPassword;

}
```

response 格式：

```java
@Data
public class UserRegisterVo {

    /**
     * id
     */
    @JsonSerialize(using= ToStringSerializer.class)
    private Long id;

    /**
     * 账号
     */
    private String userAccount;

    /**
     * 密码
     */
    private String userPassword;

    /**
     * 用户昵称
     */
    private String userName;

    /**
     * 用户头像
     */
    private String userAvatar;

    /**
     * 用户简介
     */
    private String userProfile;

    /**
     * 用户签名
     */
    private String userSignature;

    /**
     * 用户经验值
     */
    private Long userExperience;

    /**
     * 用户等级
     */
    private Integer userLevel;

    /**
     * 用户角色|枚举[UserRoleEnum]
     */
    private Integer userRole;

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

### 登录

RESTFUL 地址：/user/user/login：

```java
@RequestMapping(value = "/login", method = RequestMethod.POST)
public ResponseVo<UserLoginVo> login(@Valid @RequestBody UserLoginForm form) {
    UserLoginVo vo = userService.login(form);
    return ResponseVo.success(vo);
}
```

request 格式：

```java
@Data
public class UserLoginForm {

    /**
     * 账号
     */
    @NotBlank(message = "【账号】不能为空")
    private String userAccount;

    /**
     * 密码
     */
    @NotBlank(message = "【密码】不能为空")
    private String userPassword;

}
```

response 格式：

```java
@Data
public class UserLoginVo {

    /**
     * id
     */
    @JsonSerialize(using= ToStringSerializer.class)
    private Long id;

    /**
     * 账号
     */
    private String userAccount;

    /**
     * 密码
     */
    private String userPassword;

    /**
     * 用户昵称
     */
    private String userName;

    /**
     * 用户头像
     */
    private String userAvatar;

    /**
     * 用户简介
     */
    private String userProfile;

    /**
     * 用户签名
     */
    private String userSignature;

    /**
     * 用户经验值
     */
    private Long userExperience;

    /**
     * 用户等级
     */
    private Integer userLevel;

    /**
     * 用户角色|枚举[UserRoleEnum]
     */
    private Integer userRole;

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
     * JWT token
     */
    private String token;
}
```

### 微信小程序登录

RESTFUL 地址：/user/user/login-wx：

```java
@RequestMapping(value = "/login-wx", method = RequestMethod.POST)
public ResponseVo<UserLoginVo> loginWx(@Valid @RequestBody UserLoginForm form) {
    UserLoginVo vo = userService.loginWx(form);
    return ResponseVo.success(vo);
}
```

request 格式：

```java
@Data
public class UserLoginForm {

    /**
     * 账号
     */
    @NotBlank(message = "【账号】不能为空")
    private String userAccount;

    /**
     * 密码
     */
    @NotBlank(message = "【密码】不能为空")
    private String userPassword;

}
```

response 格式：

```java
@Data
public class UserLoginVo {

    /**
     * id
     */
    @JsonSerialize(using= ToStringSerializer.class)
    private Long id;

    /**
     * 账号
     */
    private String userAccount;

    /**
     * 密码
     */
    private String userPassword;

    /**
     * 用户昵称
     */
    private String userName;

    /**
     * 用户头像
     */
    private String userAvatar;

    /**
     * 用户简介
     */
    private String userProfile;

    /**
     * 用户签名
     */
    private String userSignature;

    /**
     * 用户经验值
     */
    private Long userExperience;

    /**
     * 用户等级
     */
    private Integer userLevel;

    /**
     * 用户角色|枚举[UserRoleEnum]
     */
    private Integer userRole;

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
     * JWT token
     */
    private String token;
}
```

### 修改用户个人资料

只能修改：userName userProfile userSignature，不能修改头像，修改头像的接口单独拿出来了

RESTFUL 地址：/user/user/modify：

```java
@RequestMapping(value = "/modify", method = RequestMethod.POST)
public ResponseVo<UserModifyVo> modify(@Valid @RequestBody UserModifyForm form) {
    form.setId(hostHolder.getUserId()); // 设置当前用户id
    UserModifyVo vo = userService.modify(form);
    return ResponseVo.success(vo);
}
```

request 格式：

```java
@Data
public class UserModifyForm {

    /**
     * id
     */
    private Long id;

    /**
     * 用户昵称
     */
    private String userName;

    /**
     * 用户简介
     */
    private String userProfile;

    /**
     * 用户签名
     */
    private String userSignature;

}
```

response 格式：

```java
@Data
public class UserModifyVo {

    /**
     * id
     */
    @JsonSerialize(using= ToStringSerializer.class)
    private Long id;

    /**
     * 用户昵称
     */
    private String userName;

    /**
     * 用户头像
     */
    private String userAvatar;

    /**
     * 用户简介
     */
    private String userProfile;

    /**
     * 用户签名
     */
    private String userSignature;

    /**
     * 用户经验值
     */
    private Long userExperience;

    /**
     * 用户等级
     */
    private Integer userLevel;

    /**
     * 用户角色|枚举[UserRoleEnum]
     */
    private Integer userRole;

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

### 修改用户头像

RESTFUL 地址：/user/user/upload-avatar：

```java
@RequestMapping(value = "/upload-avatar", method = RequestMethod.POST)
public ResponseVo<UserUploadAvatarVo> uploadAvatar(MultipartFile file) {
    UserUploadAvatarVo vo = userService.uploadAvatar(file, hostHolder.getUserId());
    return ResponseVo.success(vo);
}
```

request 格式：MultipartFile file，Vue 前端请求的示例：

```vue
<form @submit.prevent="uploadImage">
    <input type="file" @change="onFileChange" accept="image/*">
    <button type="submit">上传图片</button>
</form>
```

```js
uploadImage() {
    const formData = new FormData();
    formData.append('image', this.image);

    axios.post('http://localhost:8080/upload', formData, {
        headers: {
            'Content-Type': 'multipart/form-data'
        }
    })
        .then(response => {
        console.log('Success:', response.data);
        alert('图片上传成功！');
    })
        .catch(error => {
        console.error('Error:', error);
        alert('图片上传失败！');
    });
}
```

**需要设置 input-type=file，然后请求的时候需要设置 headers.Content-Type='multipart/form-data'**

response 格式：

```java
@Data
public class UserUploadAvatarVo {

    /**
     * id
     */
    @JsonSerialize(using= ToStringSerializer.class)
    private Long id;

    /**
     * 用户昵称
     */
    private String userName;

    /**
     * 用户头像
     */
    private String userAvatar;

    /**
     * 用户简介
     */
    private String userProfile;

    /**
     * 用户签名
     */
    private String userSignature;

    /**
     * 用户经验值
     */
    private Long userExperience;

    /**
     * 用户等级
     */
    private Integer userLevel;

    /**
     * 用户角色|枚举[UserRoleEnum]
     */
    private Integer userRole;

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

### 获取当前登录的用户信息

RESTFUL 地址：/user/user/profile：

```java
@RequestMapping(value = "/profile", method = RequestMethod.GET)
public ResponseVo<User> profile() {
    User user = userService.profile(hostHolder.getUserId());
    return ResponseVo.success(user);
}
```

request 格式：无需传递参数，服务器 ThreadLocal 中存储了当前登录的用户信息

response 格式：

```java
@Data
public class User {

    /**
     * id
     */
    private Long id;

    /**
     * 账号
     */
    private String userAccount;

    /**
     * 密码
     */
    private String userPassword;

    /**
     * 用户昵称
     */
    private String userName;

    /**
     * 用户头像
     */
    private String userAvatar;

    /**
     * 用户简介
     */
    private String userProfile;

    /**
     * 用户签名
     */
    private String userSignature;

    /**
     * 用户经验值
     */
    private Long userExperience;

    /**
     * 用户等级
     */
    private Integer userLevel;

    /**
     * 用户角色|枚举[UserRoleEnum]
     */
    private Integer userRole;

    /**
     * 新增时间
     */
    private Date createTime;

    /**
     * 修改时间
     */
    private Date updateTime;

}
```

### 增加经验

**前端禁止调用该接口，之所以暴露是为了让其它后端模块调用！**

RESTFUL 地址：/user/user/increase-experience：

```java
@RequestMapping(value = "/increase-experience", method = RequestMethod.POST)
public ResponseVo increaseExperience(@Valid @RequestBody UserIncreaseExperienceForm form) {
    form.setId(hostHolder.getUserId()); // 设置当前用户id
    userService.increaseExperience(form);
    return ResponseVo.success();
}
```

request 格式：

```java
@Data
public class UserIncreaseExperienceForm {

    /**
     * id
     */
    private Long id;

    /**
     * 增加经验值的手段
     */
    private UserExperienceIncreaseEnum experienceIncreaseEnum;

}
```

response 格式：无，success = true 即为成功