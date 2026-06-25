package com.garry.biscuit.business.form;

import com.fasterxml.jackson.annotation.JsonFormat;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

/**
 * @author Garry
 * 2024-12-13 14:14
 */
@Data
public class ProductModifyForm {

    /**
     * id
     */
    @NotNull(message = "【id】不能为空")
    private Long id;

    /**
     * 卖家id
     */
    private Long sellerId;

    /**
     * 标签名
     */
    private String categoryName;

    /**
     * 标题
     */
    private String title;

    /**
     * 商品详情
     */
    private String detail;

    // 没有图片字段

    /**
     * 成色|枚举[ProductFinenessEnum]
     */
    private Integer fineness;

    /**
     * 品牌
     */
    private String brand;

    /**
     * 型号
     */
    private String model;

    /**
     * 价格
     */
    private BigDecimal price;

    /**
     * 地点|枚举[ProductLocationEnum]
     */
    private Integer location;

    /**
     * 状态|枚举[ProductStatusEnum]
     */
    private Integer status;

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
