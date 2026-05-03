package com.project.demo.controller;

import com.project.demo.entity.MusicLibrary;
import com.project.demo.service.MusicLibraryService;
import com.project.demo.controller.base.BaseController;
import com.project.demo.service.RunSqlService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;

import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import javax.servlet.http.HttpServletRequest;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;

/**
 *音乐库：(MusicLibrary)表控制层
 *
 */
@RestController
@RequestMapping("/music_library")
public class MusicLibraryController extends BaseController<MusicLibrary,MusicLibraryService> {


    @Autowired
    private RunSqlService runSqlService;



    @PersistenceContext
    private EntityManager entityManager;
    /**
     *音乐库对象
     */
    @Autowired
    public MusicLibraryController(MusicLibraryService service) {
        setService(service);
    }

    @Autowired
    private MusicLibraryService musicLibraryService;

    @PostMapping("/add")
    @Transactional
    public Map<String, Object> add(HttpServletRequest request) throws IOException {
        Map<String,Object> paramMap = service.readBody(request.getReader());
        this.addMap(paramMap);
        return success(1);
    }
    @RequestMapping("/get_hits_list")
    public Map<String, Object> getHits(HttpServletRequest request) {
        Map<String,String> paramMap = service.readQuery(request);
        if (paramMap.get("user_id")==null||paramMap.get("user_id")==""){
        return this.getList(request);
        }else{
            String sql="SELECT\n"+
            "\t* \n"+
            "FROM\n"+
            "\tmusic_library \n"+
            "WHERE\n"+
            "\tmusic_category = (\n"+
            "\tSELECT\n"+
            "\t\tmusic_category \n"+
            "\tFROM\n"+
            "\t\tmusic_library \n"+
            "\tWHERE\n"+
            "\t\tmusic_library_id = (\n"+
            "\t\tSELECT\n"+
            "\t\t\tt1.source_id \n"+
            "\t\tFROM\n"+
            "\t\t\t( SELECT COUNT( hits_id ) AS hits_count, source_id FROM hits WHERE source_table = 'music_library' AND user_id = "+paramMap.get("user_id")+" GROUP BY source_id ) t1 \n"+
            "\t\tORDER BY\n"+
            "\t\t\thits_count DESC \n"+
            "\t\t\tLIMIT 0,\n"+
            "\t\t\t1 \n"+
            "\t\t)) \n"+
            "ORDER BY\n"+
            "\thits DESC \n"+
            "\tLIMIT 0,4";
            Query select=service.runEntitySql(sql);
            Map<String, Object> map=new HashMap<>();
            map.put("list",select.getResultList());
            map.put("count",select.getResultList().size());
            return success(map);
        }
    }

    @GetMapping("/top_hits")
    public Map<String, Object> getTopHits() {
        String sql = "SELECT music_name, hits FROM music_library ORDER BY hits DESC LIMIT 5";
        List<Object[]> results = entityManager.createNativeQuery(sql).getResultList();

        List<Map<String, Object>> list = new ArrayList<>();
        for (Object[] row : results) {
            Map<String, Object> map = new HashMap<>();
            map.put("name", row[0]);
            map.put("value", row[1]);
            list.add(map);
        }

        Map<String, Object> res = new HashMap<>();
        res.put("result", list);
        res.put("code", 0);
        return res;
    }

    @GetMapping("/age_category_preference")
    public Map<String, Object> getMusicCategoryPreferenceByAgeGroup() {
        String sql = "SELECT " +
                "  CASE " +
                "    WHEN u.age < 18 THEN '18岁以下' " +
                "    WHEN u.age BETWEEN 18 AND 25 THEN '18-25岁' " +
                "    WHEN u.age BETWEEN 26 AND 35 THEN '26-35岁' " +
                "    WHEN u.age BETWEEN 36 AND 50 THEN '36-50岁' " +
                "    ELSE '50岁以上' " +
                "  END AS age_group, " +
                "  m.music_category, " +
                "  COUNT(*) AS preference_count " +
                "FROM hits h " +
                "JOIN registered_user u ON h.user_id = u.user_id " +
                "JOIN music_library m ON h.source_id = m.music_library_id " +
                "WHERE h.source_table = 'music_library' " +
                "GROUP BY age_group, m.music_category " +
                "ORDER BY age_group";

        List<Object[]> results = entityManager.createNativeQuery(sql).getResultList();
        List<Map<String, Object>> list = new ArrayList<>();
        for (Object[] row : results) {
            Map<String, Object> item = new HashMap<>();
            item.put("age_group", row[0]);
            item.put("category", row[1]);
            item.put("count", row[2]);
            list.add(item);
        }

        Map<String, Object> res = new HashMap<>();
        res.put("result", list);
        res.put("code", 0);
        return res;
    }

    @GetMapping("/category_hits_summary")
    public Map<String, Object> getCategoryHitsSummary() {
        String sql = "SELECT music_category AS name, SUM(hits) AS value " +
                "FROM music_library GROUP BY music_category";

        List<Map<String, Object>> result = new ArrayList<>();
        List<Object[]> rows = musicLibraryService.runCountSql(sql).getResultList();
        for (Object[] row : rows) {
            Map<String, Object> map = new HashMap<>();
            map.put("name", row[0]);
            map.put("value", row[1]);
            result.add(map);
        }

        return success(result);
    }





}
