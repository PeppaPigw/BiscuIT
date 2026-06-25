package com.garry.biscuit.common.util;

import cn.hutool.core.util.ObjUtil;
import cn.hutool.core.util.StrUtil;
import com.aliyun.oss.OSS;
import com.aliyun.oss.OSSClientBuilder;
import com.garry.biscuit.common.consts.CommonConst;
import com.garry.biscuit.common.enums.ResponseEnum;
import com.garry.biscuit.common.exception.BusinessException;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.util.Arrays;

/**
 * @author Garry
 * 2024-12-13 00:09
 */
public class UploadUtil {

    public static final String[] imageSuffix = new String[]{".jpg", ".png"};

    /**
     * 上传图片到阿里云OSS
     *
     * @param file            前端传输的文件
     * @param aliDomain       阿里云OSS的域名
     * @param endpoint        阿里云OSS服务器的endpoint
     * @param accessKeyId     阿里云用户的accessKeyId
     * @param accessKeySecret 阿里云用户的accessKeySecret
     * @param bucketName      阿里云OSS的仓库名
     * @param imageType       图片类型
     * @return 外网访问文件的 url
     */
    public static String uploadImage(MultipartFile file, String aliDomain, String endpoint, String accessKeyId, String accessKeySecret, String bucketName, String imageType) {
        // 获取图片后缀，并校验
        String originalFilename;
        if (ObjUtil.isNull(file) || StrUtil.isBlank((originalFilename = file.getOriginalFilename()))) {
            throw new BusinessException(ResponseEnum.FILE_NOT_FOUND);
        }
        String suffix = originalFilename.substring(originalFilename.lastIndexOf("."));
        if (!Arrays.asList(imageSuffix).contains(suffix)) {
            throw new BusinessException(ResponseEnum.FILE_SUFFIX_ERROR);
        }
        // 生成文件名
        if (ObjUtil.isNull(imageType)) {
            imageType = "image";
        }
        String filename = imageType + "_" + CommonUtil.generateUUID(CommonConst.OSS_FILENAME_LENGTH) + suffix;
        // 上传文件到阿里云OSS
        OSS ossClient = new OSSClientBuilder().build(endpoint, accessKeyId, accessKeySecret);
        try {
            ossClient.putObject(
                    bucketName,
                    filename,
                    file.getInputStream()
            );
        } catch (IOException e) {
            throw new BusinessException(ResponseEnum.FILE_UPLOAD_ERROR);
        }
        ossClient.shutdown();
        return aliDomain + filename;
    }

    /**
     * 上传用户头像图片到阿里云OSS
     */
    public static String uploadUserAvatarImage(MultipartFile file, String aliDomain, String endpoint, String accessKeyId, String accessKeySecret, String bucketName) {
        return uploadImage(file, aliDomain, endpoint, accessKeyId, accessKeySecret, bucketName, "user_avatar");
    }

    /**
     * 上传商品照片图片到阿里云OSS
     */
    public static String uploadProductImage(MultipartFile file, String aliDomain, String endpoint, String accessKeyId, String accessKeySecret, String bucketName) {
        return uploadImage(file, aliDomain, endpoint, accessKeyId, accessKeySecret, bucketName, "product_image");
    }

    /**
     * 上传消息照片图片到阿里云OSS
     */
    public static String uploadMessageImage(MultipartFile file, String aliDomain, String endpoint, String accessKeyId, String accessKeySecret, String bucketName) {
        return uploadImage(file, aliDomain, endpoint, accessKeyId, accessKeySecret, bucketName, "message_image");
    }
}