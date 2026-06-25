package com.garry.biscuit.business.enums;

/**
 * @author Garry
 * 2024-12-06 14:19
 */
public enum ProductLocationEnum {

    DAN_FENG_YUAN(0, "丹枫园"),

    JIN_SONG_YUAN(1, "劲松园"),

    GAN_TANG_YUAN(2, "甘棠园"),

    QIN_YUAN(3, "勤园"),

    JING_YUAN(4, "静园"),

    ZONG_JIAO_LOU(5, "综教楼"),

    WEN_CUI_LOU(6, "文萃楼"),

    XU_TE_LI_TU_SHU_GUAN(7, "徐特立图书馆"),

    SHU_TONG_YUAN(8, "疏桐园"),

    LI_JIAO_LOU(9, "理教楼"),

    NAN_ZAO_CHANG(10, "南操场"),

    BO_YA_YUAN(11, "博雅园"),

    ZHI_SHAN_YUAN(12, "至善园"),

    GONG_XUN_LOU(13, "工训楼")
    ;

    ProductLocationEnum(Integer code, String msg) {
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
