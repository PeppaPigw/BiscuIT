package com.garry.biscuit.business.feign;

import com.garry.biscuit.common.domain.User;
import com.garry.biscuit.common.vo.ResponseVo;
import org.springframework.cloud.openfeign.FeignClient;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

/**
 * @author Garry
 * 2024-12-06 00:45
 */
@FeignClient(value = "user")
public interface UserFeign {

    @GetMapping("/user/user/query-user-by-id")
    ResponseVo<User> queryUserById(@RequestParam("id") Long id);
}
