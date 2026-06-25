package com.garry.biscuit.business.domain;

import lombok.Data;
import java.util.Date;

/**
 * @author Garry
 * 2024-12-11 21:26
 */
@Data
public class Category {

    /**
     * id
     */
    private Long id;

    /**
     * 标签名
     */
    private String name;

    /**
     * 新增时间
     */
    private Date createTime;

    /**
     * 修改时间
     */
    private Date updateTime;

}