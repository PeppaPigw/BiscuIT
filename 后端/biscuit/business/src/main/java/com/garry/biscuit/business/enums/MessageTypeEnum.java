package com.garry.biscuit.business.enums;

/**
 * @author Garry
 * 2024-12-06 13:44
 */
public enum MessageTypeEnum {

    TEXT(0, "文本消息"),

    IMAGE(1, "图片消息"),

    VOICE(2, "订单确认消息"),

    ;

    MessageTypeEnum(Integer code, String msg) {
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
