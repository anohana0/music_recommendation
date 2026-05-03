package com.project.demo.controller;

import com.project.demo.entity.MemberMusicLibrary;
import com.project.demo.service.MemberMusicLibraryService;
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
 *会员乐库：(MemberMusicLibrary)表控制层
 *
 */
@RestController
@RequestMapping("/member_music_library")
public class MemberMusicLibraryController extends BaseController<MemberMusicLibrary,MemberMusicLibraryService> {

    /**
     *会员乐库对象
     */
    @Autowired
    public MemberMusicLibraryController(MemberMusicLibraryService service) {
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
