package com.project.demo.controller;

import com.project.demo.controller.base.BaseController;
import com.project.demo.entity.RegisteredUser;
import com.project.demo.service.RegisteredUserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.servlet.http.HttpServletRequest;
import java.io.IOException;
import java.sql.Timestamp;
import java.util.HashMap;
import java.util.Map;


/**
 *注册用户：(RegisteredUser)表控制层
 *
 */
@RestController
@RequestMapping("/registered_user")
public class RegisteredUserController extends BaseController<RegisteredUser,RegisteredUserService> {

    /**
     *注册用户对象
     */
    @Autowired
    public RegisteredUserController(RegisteredUserService service) {
        setService(service);
    }
    @Autowired
    RegisteredUserService registeredUserService;

    @PostMapping("/add")
    @Transactional
    public Map<String, Object> add(HttpServletRequest request) throws IOException {
        Map<String,Object> paramMap = service.readBody(request.getReader());
        this.addMap(paramMap);
        return success(1);
    }

    @PostMapping("set_member_status")
    public Map<String, Object> setMemberStatus(@RequestBody Map<String, Object> map, HttpServletRequest request) {
        Integer userId = (Integer) map.get("user_id");
        String memberStatus = (String) map.get("member_or_not");

        Map<String, Object> form = new HashMap<>();
        form.put("member_or_not", memberStatus);
        form.put("update_time", new Timestamp(System.currentTimeMillis()));

        Map<String, String> query = new HashMap<>();
        query.put("user_id", String.valueOf(userId));

        registeredUserService.update(query, registeredUserService.readConfig(request), form);
        return success(1);
    }



}
