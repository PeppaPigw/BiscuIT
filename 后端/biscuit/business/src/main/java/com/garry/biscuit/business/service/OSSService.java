package com.garry.biscuit.business.service;

import org.springframework.web.multipart.MultipartFile;

/**
 * @author Garry
 * 2024-12-13 00:48
 */
public interface OSSService {

    /**
     * 上传商品图片至OSS，返回url
     */
    String uploadProductImage(MultipartFile file);

    /**
     * 上传消息图片至OSS，返回url
     */
    String uploadMessageImage(MultipartFile file);
}
