package com.garry.biscuit.business.service.impl;

import com.garry.biscuit.business.service.OSSService;
import com.garry.biscuit.common.util.UploadUtil;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

/**
 * @author Garry
 * 2024-12-13 00:49
 */
@Slf4j
@Service
public class OSSServiceImpl implements OSSService {

    @Value("${aliyun.oss.aliDomain}")
    private String aliDomain;

    @Value("${aliyun.oss.endpoint}")
    private String endpoint;

    @Value("${aliyun.oss.accessKeyId}")
    private String accessKeyId;

    @Value("${aliyun.oss.accessKeySecret}")
    private String accessKeySecret;

    @Value("${aliyun.oss.bucketName}")
    private String bucketName;

    @Override
    public String uploadProductImage(MultipartFile file) {
        return UploadUtil.uploadProductImage(file, aliDomain, endpoint, accessKeyId, accessKeySecret, bucketName);
    }

    @Override
    public String uploadMessageImage(MultipartFile file) {
        return UploadUtil.uploadMessageImage(file, aliDomain, endpoint, accessKeyId, accessKeySecret, bucketName);
    }
}
