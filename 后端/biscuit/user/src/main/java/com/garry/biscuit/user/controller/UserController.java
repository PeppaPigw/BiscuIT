package com.garry.biscuit.user.controller;

import com.garry.biscuit.common.util.HostHolder;
import com.garry.biscuit.common.vo.ResponseVo;
import com.garry.biscuit.common.vo.UserLoginVo;
import com.garry.biscuit.user.domain.User;
import com.garry.biscuit.user.form.UserIncreaseExperienceForm;
import com.garry.biscuit.user.form.UserLoginForm;
import com.garry.biscuit.user.form.UserModifyForm;
import com.garry.biscuit.user.form.UserRegisterForm;
import com.garry.biscuit.user.service.UserService;
import com.garry.biscuit.user.vo.UserModifyVo;
import com.garry.biscuit.user.vo.UserRegisterVo;
import com.garry.biscuit.user.vo.UserUploadAvatarVo;
import jakarta.annotation.Resource;
import jakarta.validation.Valid;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

/**
 * @author Garry
 * 2024-12-03 23:48
 */
@RestController
@RequestMapping(value = "/user")
public class UserController {
    @Resource
    private UserService userService;

    @Resource
    private HostHolder hostHolder;

    @RequestMapping(value = "/register", method = RequestMethod.POST)
    public ResponseVo<UserRegisterVo> register(@Valid @RequestBody UserRegisterForm form) {
        UserRegisterVo vo = userService.register(form);
        return ResponseVo.success(vo);
    }

    @RequestMapping(value = "/login", method = RequestMethod.POST)
    public ResponseVo<UserLoginVo> login(@Valid @RequestBody UserLoginForm form) {
        UserLoginVo vo = userService.login(form);
        return ResponseVo.success(vo);
    }

    /**
     * 微信小程序专用的登录接口，会自动注册和登录
     */
    @RequestMapping(value = "/login-wx", method = RequestMethod.POST)
    public ResponseVo<UserLoginVo> loginWx(@Valid @RequestBody UserLoginForm form) {
        UserLoginVo vo = userService.loginWx(form);
        return ResponseVo.success(vo);
    }

    @RequestMapping(value = "/modify", method = RequestMethod.POST)
    public ResponseVo<UserModifyVo> modify(@Valid @RequestBody UserModifyForm form) {
        form.setId(hostHolder.getUserId()); // 设置当前用户id
        UserModifyVo vo = userService.modify(form);
        return ResponseVo.success(vo);
    }

    @RequestMapping(value = "/upload-avatar", method = RequestMethod.POST)
    public ResponseVo<UserUploadAvatarVo> uploadAvatar(MultipartFile file) {
        UserUploadAvatarVo vo = userService.uploadAvatar(file, hostHolder.getUserId());
        return ResponseVo.success(vo);
    }

    @RequestMapping(value = "/profile/{id}", method = RequestMethod.GET)
    public ResponseVo<User> profile(@PathVariable("id") Long id) {
        User user = userService.profile(id);
        return ResponseVo.success(user);
    }

    /**
     * 主要用于 openFeign 调用，完成交易经验+5
     */
    @RequestMapping(value = "/increase-experience", method = RequestMethod.POST)
    public ResponseVo increaseExperience(@Valid @RequestBody UserIncreaseExperienceForm form) {
        form.setId(hostHolder.getUserId()); // 设置当前用户id
        userService.increaseExperience(form);
        return ResponseVo.success();
    }

    /**
     * 主要用于 openFeign 调用
     */
    @RequestMapping(value = "/query-user-by-id", method = RequestMethod.GET)
    public ResponseVo<User> queryUserById(Long id) {
        User user = userService.profile(id);
        return ResponseVo.success(user);
    }
}
