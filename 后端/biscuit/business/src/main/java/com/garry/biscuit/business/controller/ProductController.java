package com.garry.biscuit.business.controller;

import com.garry.biscuit.business.domain.Product;
import com.garry.biscuit.business.form.*;
import com.garry.biscuit.business.service.ProductService;
import com.garry.biscuit.business.vo.ProductDetailVo;
import com.garry.biscuit.business.vo.ProductRecommendVo;
import com.garry.biscuit.business.vo.ProductSearchVo;
import com.garry.biscuit.common.util.HostHolder;
import com.garry.biscuit.common.vo.PageVo;
import com.garry.biscuit.common.vo.ResponseVo;
import jakarta.annotation.Resource;
import jakarta.validation.Valid;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.util.List;

/**
 * @author Garry
 * 2024-12-05 23:05
 */
@RestController
@RequestMapping(value = "/product")
public class ProductController {
    @Resource
    private ProductService productService;

    @Resource
    private HostHolder hostHolder;

    /**
     * 创建商品，自己是卖家，不能上传图片
     */
    @RequestMapping(value = "/add", method = RequestMethod.POST)
    public ResponseVo<Product> add(@Valid @RequestBody ProductAddForm form) {
        form.setSellerId(hostHolder.getUser().getId());
        Product product = productService.add(form);
        return ResponseVo.success(product);
    }

    /**
     * 修改商品，自己是卖家，不能上传图片
     */
    @RequestMapping(value = "/modify", method = RequestMethod.POST)
    public ResponseVo modify(@Valid @RequestBody ProductModifyForm form) {
        form.setSellerId(hostHolder.getUser().getId());
        productService.modify(form);
        return ResponseVo.success();
    }

    /**
     * 新增图片
     */
    @RequestMapping(value = "/add-picture/{product_id}", method = RequestMethod.POST)
    public ResponseVo addPicture(@PathVariable("product_id") Long productId, MultipartFile file) {
        productService.addPicture(productId, file);
        return ResponseVo.success();
    }

    /**
     * 修改图片
     */
    @RequestMapping(value = "/modify-picture/{product_id}", method = RequestMethod.POST)
    public ResponseVo modifyPicture(@PathVariable("product_id") Long productId, MultipartFile file, Integer index) {
        productService.modifyPicture(productId, file, index);
        return ResponseVo.success();
    }

    /**
     * 主页给用户推荐商品
     */
    @RequestMapping(value = "/recommend", method = RequestMethod.GET)
    public ResponseVo<PageVo<ProductRecommendVo>> recommend(@Valid ProductRecommendForm form) {
        form.setUserId(hostHolder.getUserId());
        PageVo<ProductRecommendVo> vo = productService.recommend(form);
        return ResponseVo.success(vo);
    }

    @RequestMapping(value = "/my-product", method = RequestMethod.GET)
    public ResponseVo<List<Product>> myProduct() {
        List<Product> vo = productService.myProduct(hostHolder.getUserId());
        return ResponseVo.success(vo);
    }

    /**
     * 获取商品详情页信息
     */
    @RequestMapping(value = "/detail/{product_id}", method = RequestMethod.GET)
    public ResponseVo<ProductDetailVo> detail(@PathVariable("product_id") Long productId) {
        ProductDetailVo vo = productService.detail(productId);
        return ResponseVo.success(vo);
    }

    /**
     * 搜索
     */
    @RequestMapping(value = "/search", method = RequestMethod.GET)
    public ResponseVo<PageVo<ProductSearchVo>> search(@Valid ProductSearchForm form) {
        PageVo<ProductSearchVo> vo = productService.search(form);
        return ResponseVo.success(vo);
    }

    /**
     * 完成订单
     */
    @RequestMapping(value = "/finish-order", method = RequestMethod.POST)
    public ResponseVo finishOrder(@Valid @RequestBody ProductFinishOrderForm form) {
        productService.finishOrder(form);
        return ResponseVo.success();
    }
}
