package com.garry.biscuit.business.form;

import jakarta.validation.constraints.NotNull;
import lombok.Data;

/**
 * @author Garry
 * 2024-12-06 16:49
 */
@Data
public class PreferenceModifyForm {

    /**
     * 用户id
     */
    private Long userId;

    /**
     * 标签名
     */
    @NotNull(message = "【标签名】不能为空")
    private String categoryName;

    /**
     * 修改的值
     */
    @NotNull(message = "【修改的值】不能为空")
    private Integer modifyNumber;
}
