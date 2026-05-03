package com.project.demo.controller;

import com.project.demo.entity.MembershipPackage;
import com.project.demo.service.MembershipPackageService;
import com.project.demo.controller.base.BaseController;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;

import javax.persistence.Query;
import javax.servlet.http.HttpServletRequest;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;


/**
 *会员套餐：(MembershipPackage)表控制层
 *
 */
@RestController
@RequestMapping("/membership_package")
public class MembershipPackageController extends BaseController<MembershipPackage,MembershipPackageService> {

    /**
     *会员套餐对象
     */
    @Autowired
    public MembershipPackageController(MembershipPackageService service) {
        setService(service);
    }

    @PostMapping("/add")
    @Transactional
    public Map<String, Object> add(HttpServletRequest request) throws IOException {
        Map<String,Object> paramMap = service.readBody(request.getReader());
        this.addMap(paramMap);
        return success(1);
    }

}
