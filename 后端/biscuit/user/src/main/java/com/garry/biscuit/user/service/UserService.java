package com.garry.biscuit.user.service;

import com.garry.biscuit.common.vo.PageVo;
import com.garry.biscuit.common.vo.UserLoginVo;
import com.garry.biscuit.user.domain.User;
import com.garry.biscuit.user.form.*;
import com.garry.biscuit.user.vo.UserModifyVo;
import com.garry.biscuit.user.vo.UserQueryVo;
import com.garry.biscuit.user.vo.UserRegisterVo;
import com.garry.biscuit.user.vo.UserUploadAvatarVo;
import org.springframework.web.multipart.MultipartFile;

import java.util.List;

/**
 * @author Garry
 * 2024-12-04 09:57
 */
public interface UserService {
    /**
     * 插入新用户，或修改已有的用户
     * 如果 form.id = null，则为插入；
     * 如果 form.id != null，则为修改
     */
    void save(UserSaveForm form);

    /**
     * 查询所有的用户，支持分页
     */
    PageVo<UserQueryVo> queryList(UserQueryForm form);

    /**
     * 根据 id 删除用户
     */
    void delete(Long id);

    /**
     * 通过账号和密码注册
     * 存储密码时需要增加盐值
     */
    UserRegisterVo register(UserRegisterForm form);

    /**
     * 通过账号和密码登录
     * 返回 JWT token
     */
    UserLoginVo login(UserLoginForm form);

    /**
     * 微信小程序专用的登录接口，会自动注册和登录
     * 通过账号和密码登录
     * 返回 JWT token
     */
    UserLoginVo loginWx(UserLoginForm form);

    /**
     * 用户修改个人信息
     * 不能修改账号和密码
     * 不支持修改头像图片，头像图片专门用一个接口
     */
    UserModifyVo modify(UserModifyForm form);

    /**
     * 修改用户的头像，并返回修改后的用户详细信息
     */
    UserUploadAvatarVo uploadAvatar(MultipartFile file, Long id);

    /**
     * 获取用户信息
     */
    User profile(Long id);

    /**
     * 增加用户经验值
     */
    void increaseExperience(UserIncreaseExperienceForm form);

    /**
     * 根据 id 列表查询用户
     */
    PageVo<User> queryUsersByIds(List<Long> ids, Integer pageNum, Integer pageSize);
}
