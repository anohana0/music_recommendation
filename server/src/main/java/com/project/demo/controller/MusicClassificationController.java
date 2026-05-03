package com.project.demo.controller;

import com.project.demo.entity.MusicClassification;
import com.project.demo.service.MusicClassificationService;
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
 *音乐分类：(MusicClassification)表控制层
 *
 */
@RestController
@RequestMapping("/music_classification")
public class MusicClassificationController extends BaseController<MusicClassification,MusicClassificationService> {

    /**
     *音乐分类对象
     */
    @Autowired
    public MusicClassificationController(MusicClassificationService service) {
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
