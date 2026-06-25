package com.garry.biscuit.business.controller;

import com.garry.biscuit.business.service.FollowService;
import com.garry.biscuit.common.domain.User;
import com.garry.biscuit.business.form.*;
import com.garry.biscuit.common.util.HostHolder;
import com.garry.biscuit.common.vo.PageVo;
import com.garry.biscuit.common.vo.ResponseVo;
import jakarta.annotation.Resource;
import jakarta.validation.Valid;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RestController;

/**
 * @author Garry
 * 2024-12-05 23:05
 */
@RestController
@RequestMapping(value = "/follow")
public class FollowController {
    @Resource
    private FollowService followService;

    @Resource
    private HostHolder hostHolder;

    @RequestMapping(value = "/follow/{toId}", method = RequestMethod.POST)
    public ResponseVo follow(@PathVariable Long toId) {
        followService.follow(hostHolder.getUserId(), toId);
        return ResponseVo.success();
    }

    @RequestMapping(value = "/count-follower/{user_id}", method = RequestMethod.GET)
    public ResponseVo<Integer> countFollower(@PathVariable("user_id") Long userId) {
        Integer countFollower = followService.countFollower(userId);
        return ResponseVo.success(countFollower);
    }

    @RequestMapping(value = "/count-followee/{user_id}", method = RequestMethod.GET)
    public ResponseVo<Integer> countFollowee(@PathVariable("user_id") Long userId) {
        Integer countFollowee = followService.countFollowee(userId);
        return ResponseVo.success(countFollowee);
    }

    @RequestMapping(value = "/cancel-follow/{toId}", method = RequestMethod.DELETE)
    public ResponseVo cancelFollow(@PathVariable Long toId) {
        followService.cancelFollow(hostHolder.getUserId(), toId);
        return ResponseVo.success();
    }

    @RequestMapping(value = "/followees", method = RequestMethod.GET)
    public ResponseVo<PageVo<User>> followees(@Valid FollowFolloweesForm form) {
        PageVo<User> vo = followService.followees(form);
        return ResponseVo.success(vo);
    }

    @RequestMapping(value = "/is-followed/{from_id}/{to_id}", method = RequestMethod.GET)
    public ResponseVo<Boolean> isFollowed(@PathVariable("from_id") Long fromId, @PathVariable("to_id") Long toId) {
        Boolean followed = followService.isFollowed(fromId, toId);
        return ResponseVo.success(followed);
    }
}
