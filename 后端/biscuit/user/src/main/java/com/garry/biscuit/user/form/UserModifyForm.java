package com.garry.biscuit.user.form;

import lombok.Data;

/**
 * @author Garry
 * 2024-12-05 20:54
 */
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
