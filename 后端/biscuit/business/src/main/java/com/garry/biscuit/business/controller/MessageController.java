package com.garry.biscuit.business.controller;

import cn.hutool.core.util.ObjUtil;
import com.garry.biscuit.business.form.MessageQueryForm;
import com.garry.biscuit.business.form.MessageSaveForm;
import com.garry.biscuit.business.form.MessageSavePictureForm;
import com.garry.biscuit.business.service.MessageService;
import com.garry.biscuit.business.vo.MessageQueryVo;
import com.garry.biscuit.common.util.HostHolder;
import com.garry.biscuit.common.vo.PageVo;
import com.garry.biscuit.common.vo.ResponseVo;
import jakarta.annotation.Resource;
import jakarta.validation.Valid;
import org.springframework.web.bind.annotation.*;

/**
 * @author Garry
 * 2024-12-05 23:05
 */
@RestController
@RequestMapping(value = "/message")
public class MessageController {
    @Resource
    private MessageService messageService;

    @Resource
    private HostHolder hostHolder;

    /**
     * 发送文字消息，当前用户时from_id，只能插入，因此 id 不能传过来
     */
    @RequestMapping(value = "/save", method = RequestMethod.POST)
    public ResponseVo save(@Valid @RequestBody MessageSaveForm form) {
        if (ObjUtil.isNull(form.getId())) { // 发送新消息时，才会自动设置 fromId
            form.setFromId(hostHolder.getUserId());
        }
        messageService.save(form);
        return ResponseVo.success();
    }

    /**
     * 传图片专用，当前用户时from_id，只能插入，因此 id 不能传过来
     */
    @RequestMapping(value = "/save-picture", method = RequestMethod.POST)
    public ResponseVo savePicture(@Valid @RequestBody MessageSavePictureForm form) {
        if (ObjUtil.isNull(form.getId())) { // 发送新消息时，才会自动设置 fromId
            form.setFromId(hostHolder.getUserId());
        }
        messageService.savePicture(form);
        return ResponseVo.success();
    }

    /**
     * 不采用 websocket，而是前端轮询此接口
     */
    @RequestMapping(value = "/query-list", method = RequestMethod.GET)
    public ResponseVo<PageVo<MessageQueryVo>> queryList(@Valid MessageQueryForm form) {
        form.setUserRole(hostHolder.getUser().getUserRole());
        PageVo<MessageQueryVo> vo = messageService.queryList(form);
        return ResponseVo.success(vo);
    }

    /**
     * 阅读conversationId下所有ToId=自己的消息
     */
    @RequestMapping(value = "/read/{conversation_id}", method = RequestMethod.POST)
    public ResponseVo read(@PathVariable("conversation_id") Long conversationId) {
        messageService.read(conversationId, hostHolder.getUserId());
        return ResponseVo.success();
    }
}
