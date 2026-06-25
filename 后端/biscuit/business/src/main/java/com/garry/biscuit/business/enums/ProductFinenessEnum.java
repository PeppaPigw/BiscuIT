package com.garry.biscuit.business.enums;

/**
 * @author Garry
 * 2024-12-06 14:17
 */
public enum ProductFinenessEnum {

    COMPLETELY_NEW(0, "全新未拆封"),

    ALMOST_NEW(1, "几乎全新"),

    USED(2, "轻度使用痕迹"),

    OLD(3, "明显使用痕迹"),

    ;

    ProductFinenessEnum(Integer code, String msg) {
        this.code = code;
        this.msg = msg;
    }

    public Integer getCode() {
        return code;
    }

    public String getMsg() {
        return msg;
    }

    private Integer code;

    private String msg;


}
