package com.garry.biscuit.user.service;

import org.springframework.web.multipart.MultipartFile;

/**
 * @author Garry
 * 2024-12-13 00:48
 */
public interface OSSService {

    /**
     * 上传用户头像图片到阿里云OSS，返回url
     */
    String uploadUserAvatar(MultipartFile file);
}
