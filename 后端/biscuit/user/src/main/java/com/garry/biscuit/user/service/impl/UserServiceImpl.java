package com.garry.biscuit.user.service.impl;

import cn.hutool.core.bean.BeanUtil;
import cn.hutool.core.collection.CollUtil;
import cn.hutool.core.date.DateTime;
import cn.hutool.core.date.DateUtil;
import cn.hutool.core.util.ObjectUtil;
import cn.hutool.core.util.StrUtil;
import com.garry.biscuit.common.enums.ResponseEnum;
import com.garry.biscuit.common.enums.UserRoleEnum;
import com.garry.biscuit.common.exception.BusinessException;
import com.garry.biscuit.common.util.CommonUtil;
import com.garry.biscuit.common.util.JWTUtil;
import com.garry.biscuit.common.vo.PageVo;
import com.garry.biscuit.common.vo.UserLoginVo;
import com.garry.biscuit.user.domain.Token;
import com.garry.biscuit.user.domain.TokenExample;
import com.garry.biscuit.user.domain.User;
import com.garry.biscuit.user.domain.UserExample;
import com.garry.biscuit.user.enums.UserExperienceIncreaseEnum;
import com.garry.biscuit.user.form.*;
import com.garry.biscuit.user.mapper.TokenMapper;
import com.garry.biscuit.user.mapper.UserMapper;
import com.garry.biscuit.user.service.OSSService;
import com.garry.biscuit.user.service.TokenService;
import com.garry.biscuit.user.service.UserService;
import com.garry.biscuit.user.vo.UserModifyVo;
import com.garry.biscuit.user.vo.UserQueryVo;
import com.garry.biscuit.user.vo.UserRegisterVo;
import com.garry.biscuit.user.vo.UserUploadAvatarVo;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import jakarta.annotation.Resource;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.util.Date;
import java.util.List;

/**
 * @author Garry
 * 2024-12-04 09:57
 */
@Slf4j
@Service
public class UserServiceImpl implements UserService {

    private final String salt = "biscuit";

    @Resource
    private UserMapper userMapper;

    @Resource
    private TokenService tokenService;

    @Resource
    private TokenMapper tokenMapper;

    @Resource
    private OSSService ossService;

    @Override
    public void save(UserSaveForm form) {
        User user = BeanUtil.copyProperties(form, User.class);
        DateTime now = DateTime.now();

        if (ObjectUtil.isNull(user.getId())) { // 插入
            // 插入时要看数据库有没有唯一键约束，在此校验唯一键约束，防止出现 DuplicationKeyException
            UserExample userExample = new UserExample();
            userExample.createCriteria()
                    .andUserAccountEqualTo(user.getUserAccount());
            if (userMapper.countByExample(userExample) > 0) {
                throw new BusinessException(ResponseEnum.USER_USER_ACCOUNT_EXIST);
            }
            // 对Id、createTime、updateTime 重新赋值
            long id = CommonUtil.getSnowflakeNextId();
            user.setId(id);
            user.setCreateTime(now);
            user.setUpdateTime(now);
            // 可能还需要重新赋值其它的字段
            if (StrUtil.isBlank(user.getUserName())) {
                user.setUserName("biscuit_" + id);
            }
            user.setUserExperience(0L);
            user.setUserLevel(0);
            user.setUserRole(UserRoleEnum.USER.getCode());
            userMapper.insert(user);
            log.info("插入用户：{}", user);
        } else { // 修改
            user.setUpdateTime(now);
            userMapper.updateByPrimaryKeySelective(user);
            log.info("修改用户：{}", user);
        }
    }

    @Override
    public PageVo<UserQueryVo> queryList(UserQueryForm form) {
        UserExample userExample = new UserExample();
        userExample.setOrderByClause("update_time desc"); // 最新更新的数据，最先被查出来
        // 这里自定义一些过滤的条件，比如:
//        // 用户只能查自己 userId 下的用户
//        UserExample.Criteria criteria = userExample.createCriteria();
//        if (ObjectUtil.isNotNull(form.getUserId()) {
//            criteria.andUserIdEqualTo(form.getUserId());
//        }
        PageHelper.startPage(form.getPageNum(), form.getPageSize());
        List<User> users = userMapper.selectByExample(userExample);
        PageInfo<User> pageInfo = new PageInfo<>(users);
        List<UserQueryVo> voList = BeanUtil.copyToList(pageInfo.getList(), UserQueryVo.class);
        PageVo<UserQueryVo> vo = BeanUtil.copyProperties(pageInfo, PageVo.class);
        vo.setList(voList);
        vo.setMsg("查询用户列表成功");
        return vo;
    }

    @Override
    public void delete(Long id) {
        userMapper.deleteByPrimaryKey(id);
    }

    @Override
    public UserRegisterVo register(UserRegisterForm form) {
        // 查询账号是否重复
        String userAccount = form.getUserAccount();
        UserExample userExample = new UserExample();
        userExample.createCriteria().andUserAccountEqualTo(userAccount);
        if (userMapper.countByExample(userExample) > 0) {
            throw new BusinessException(ResponseEnum.USER_USER_ACCOUNT_EXIST);
        }
        // 密码加密
        String password = form.getUserPassword();
        String passwordMd5 = CommonUtil.md5Encryption(password + salt);
        form.setUserPassword(passwordMd5);
        // 插入用户
        UserSaveForm userSaveForm = BeanUtil.copyProperties(form, UserSaveForm.class);
        save(userSaveForm);
        // 通过唯一键 user_account 查找出刚刚插入的用户
        userExample = new UserExample();
        userExample.createCriteria().andUserAccountEqualTo(userAccount);
        User user = userMapper.selectByExample(userExample).get(0);
        return BeanUtil.copyProperties(user, UserRegisterVo.class);
    }

    @Override
    public UserLoginVo login(UserLoginForm form) {
        // 查询账号是否存在
        UserExample userExample = new UserExample();
        userExample.createCriteria()
                .andUserAccountEqualTo(form.getUserAccount());
        List<User> users = userMapper.selectByExample(userExample);
        if (CollUtil.isEmpty(users)) {
            throw new BusinessException(ResponseEnum.USER_USER_ACCOUNT_NOT_EXIST);
        }
        // 校验密码
        String targetPassword = users.get(0).getUserPassword();
        if (!targetPassword.equals(CommonUtil.md5Encryption(form.getUserPassword() + salt))) {
            throw new BusinessException(ResponseEnum.USER_USER_PASSWORD_ERROR);
        }
        // 生成 JWT token
        UserLoginVo vo = BeanUtil.copyProperties(users.get(0), UserLoginVo.class);
        String token = JWTUtil.createToken(vo);
        vo.setToken(token);
        // 检查最近的一次token是否是今天，不是则增加经验
        checkToken(vo, token);
        return vo;
    }

    @Override
    public UserLoginVo loginWx(UserLoginForm form) {
        // 查询账号是否存在
        UserExample userExample = new UserExample();
        userExample.createCriteria()
                .andUserAccountEqualTo(form.getUserAccount());
        List<User> users = userMapper.selectByExample(userExample);
        if (CollUtil.isEmpty(users)) {
            // 创建新用户，完成注册+登录的功能
            UserRegisterForm userRegisterForm = BeanUtil.copyProperties(form, UserRegisterForm.class);
            userRegisterForm.setUserName(form.getUserAccount());
            UserRegisterVo registerVo = register(userRegisterForm);
            UserLoginVo vo = BeanUtil.copyProperties(registerVo, UserLoginVo.class);
            // 生成 JWT token
            String token = JWTUtil.createToken(vo);
            vo.setToken(token);
            // 检查最近的一次token是否是今天，不是则增加经验
            checkToken(vo, token);
            return vo;

        } else {
            // 校验密码
            String targetPassword = users.get(0).getUserPassword();
            if (!targetPassword.equals(CommonUtil.md5Encryption(form.getUserPassword() + salt))) {
                throw new BusinessException(ResponseEnum.USER_USER_PASSWORD_ERROR);
            }
            // 生成 JWT token
            UserLoginVo vo = BeanUtil.copyProperties(users.get(0), UserLoginVo.class);
            String token = JWTUtil.createToken(vo);
            vo.setToken(token);
            // 检查最近的一次token是否是今天，不是则增加经验
            checkToken(vo, token);
            return vo;
        }
    }

    /**
     * 检查最近的一次token是否是今天，不是则增加经验
     * 将 token 存入数据库
     */
    private void checkToken(UserLoginVo vo, String token) {
        // 检查最近的一次token是否是今天，不是则增加经验
        TokenSaveForm tokenSaveForm = new TokenSaveForm();
        TokenExample tokenExample = new TokenExample();
        tokenExample.createCriteria()
                .andUserIdEqualTo(vo.getId());
        tokenExample.setOrderByClause("create_time desc");
        List<Token> tokens = tokenMapper.selectByExample(tokenExample);
        boolean flag = true;
        if (CollUtil.isNotEmpty(tokens)) {
            Date latestCreateTime = tokens.get(0).getCreateTime();
            if (DateUtil.isSameDay(latestCreateTime, new Date())) {
                flag = false;
            }
        }
        if (flag) {
            UserIncreaseExperienceForm userIncreaseExperienceForm = new UserIncreaseExperienceForm();
            userIncreaseExperienceForm.setId(vo.getId());
            userIncreaseExperienceForm.setExperienceIncreaseEnum(UserExperienceIncreaseEnum.LOGIN);
            increaseExperience(userIncreaseExperienceForm);
        }
        // 将 token 存入数据库
        tokenSaveForm.setUserId(vo.getId());
        tokenSaveForm.setJwt(token);
        tokenService.save(tokenSaveForm);
    }

    @Override
    public UserModifyVo modify(UserModifyForm form) {
        UserSaveForm userSaveForm = BeanUtil.copyProperties(form, UserSaveForm.class);
        save(userSaveForm);
        User user = profile(form.getId());
        return BeanUtil.copyProperties(user, UserModifyVo.class);
    }

    @Override
    public UserUploadAvatarVo uploadAvatar(MultipartFile file, Long id) {
        User user = profile(id);
        UserSaveForm userSaveForm = BeanUtil.copyProperties(user, UserSaveForm.class);
        String userAvatar = ossService.uploadUserAvatar(file);
        userSaveForm.setUserAvatar(userAvatar);
        save(userSaveForm);
        return BeanUtil.copyProperties(profile(id), UserUploadAvatarVo.class);
    }

    @Override
    public User profile(Long id) {
        return userMapper.selectByPrimaryKey(id);
    }

    @Override
    public void increaseExperience(UserIncreaseExperienceForm form) {
        User user = userMapper.selectByPrimaryKey(form.getId());
        user.setUserExperience(user.getUserExperience() + form.getExperienceIncreaseEnum().getExperience());
        userMapper.updateByPrimaryKey(user);
        log.info("为用户{}增加{}经验", form.getId() ,form.getExperienceIncreaseEnum().getExperience());
    }

    @Override
    public PageVo<User> queryUsersByIds(List<Long> ids, Integer pageNum, Integer pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        UserExample userExample = new UserExample();
        userExample.createCriteria()
                .andIdIn(ids);
        List<User> users = userMapper.selectByExample(userExample);
        PageInfo<User> pageInfo = new PageInfo<>(users);
        PageVo<User> vo = BeanUtil.copyProperties(pageInfo, PageVo.class);
        return vo;
    }
}
