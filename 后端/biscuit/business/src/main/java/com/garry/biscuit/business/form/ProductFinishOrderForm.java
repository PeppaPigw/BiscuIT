package com.garry.biscuit.business.form;

import jakarta.validation.constraints.NotNull;
import lombok.Data;

/**
 * @author Garry
 * 2024-12-11 21:42
 */
@Data
public class ProductFinishOrderForm {

    /**
     * 商品id
     */
    @NotNull(message = "【商品id】不能为空")
    private Long productId;

    /**
     * 卖家id
     */
    @NotNull(message = "【卖家id】不能为空")
    private Long sellerId;

    /**
     * 买家Id
     */
    @NotNull(message = "【买家Id】不能为空")
    private Long buyerId;

}
