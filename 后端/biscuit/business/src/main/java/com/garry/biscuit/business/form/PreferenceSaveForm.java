package com.garry.biscuit.business.form;

import com.fasterxml.jackson.annotation.JsonFormat;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

import java.util.Date;

/**
 * @author Garry
 * 2024-12-11 21:35
 */
@Data
public class PreferenceSaveForm {

    /**
     * id
     */
    private Long id;

    /**
     * 用户id
     */
    @NotNull(message = "【用户id】不能为空")
    private Long userId;

    /**
     * 标签名
     */
    @NotBlank(message = "【标签名】不能为空")
    private String categoryName;

    /**
     * 偏好值
     */
    @NotNull(message = "【偏好值】不能为空")
    private Integer number;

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
