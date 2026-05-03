
package com.project.demo.controller;

import com.project.demo.entity.RecommendationLog;
import com.project.demo.service.RecommendationLogService;
import com.project.demo.controller.base.BaseController;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import javax.transaction.Transactional;
import javax.servlet.http.HttpServletRequest;
import java.io.IOException;
import java.util.*;

/**
 * 推荐控制器 RecommendationController
 */
@RestController
@RequestMapping("/recommendation")
public class RecommendationController extends BaseController<RecommendationLog, RecommendationLogService> {

    @Autowired
    public RecommendationController(RecommendationLogService service) {
        setService(service);
    }

    /**
     * 添加推荐记录（推荐时调用）
     */
    @PostMapping("/log")
    @Transactional
    public Map<String, Object> logRecommendation(HttpServletRequest request) throws IOException {
        Map<String, Object> paramMap = service.readBody(request.getReader());

        RecommendationLog log = new RecommendationLog();
        log.setUserId((Integer) paramMap.get("user_id"));
        log.setMusicId((Integer) paramMap.get("music_id"));
        log.setClicked(0);  // 初始未点击

        RecommendationLog saved = service.saveAndReturn(log);  // ⬅️ 会返回包含 ID 的实体
        return success(saved.getId());  // ⬅️ 返回插入后的主键 ID

    }


    /**
     * 用户点击后进行反馈（更新 clicked 字段为 1）
     */
    @PostMapping("/click")
    @Transactional
    public Map<String, Object> markAsClicked(@RequestBody Map<String, Object> paramMap) {
        if (!paramMap.containsKey("user_id") || !paramMap.containsKey("music_id")) {
            return error(400, "缺少参数");
        }

        Integer userId = Integer.parseInt(paramMap.get("user_id").toString());
        Integer musicId = Integer.parseInt(paramMap.get("music_id").toString());

        String sql = "UPDATE recommendation_log SET clicked = 1 WHERE user_id = " + userId + " AND music_id = " + musicId;
        service.runCountSql(sql).executeUpdate();

        return success("点击反馈成功");
    }

    @GetMapping("/active_user_trend")
    public Map<String, Object> getActiveUserTrend() {
        String sql = "SELECT DATE(recommended_time) AS date, COUNT(DISTINCT user_id) AS count " +
                "FROM recommendation_log " +
                "GROUP BY DATE(recommended_time) " +
                "ORDER BY date DESC " +
                "LIMIT 7";

        List<Map<String, Object>> result = new ArrayList<>();
        List<Object[]> rows = service.runCountSql(sql).getResultList();
        for (Object[] row : rows) {
            Map<String, Object> map = new HashMap<>();
            map.put("date", String.valueOf(row[0]));
            map.put("count", ((Number) row[1]).intValue());
            result.add(map);
        }

        // 输出确认是否执行
        System.out.println("active_user_trend 方法已调用，返回条数：" + result.size());

        // 按日期升序
        result.sort(Comparator.comparing(m -> (String) m.get("date")));

        return success(result);
    }

    @GetMapping("/click_through_rate")
    public Map<String, Object> getClickThroughRate() {
        String sql = "SELECT DATE(recommended_time) AS date, " +
                "COUNT(*) AS total, " +
                "SUM(CASE WHEN clicked = 1 THEN 1 ELSE 0 END) AS clicked " +
                "FROM recommendation_log " +
                "GROUP BY DATE(recommended_time) " +
                "ORDER BY date DESC LIMIT 7";

        List<Object[]> rows = service.runCountSql(sql).getResultList();
        List<Map<String, Object>> result = new ArrayList<>();
        for (Object[] row : rows) {
            String date = String.valueOf(row[0]);
            int total = ((Number) row[1]).intValue();
            int clicked = ((Number) row[2]).intValue();
            double ctr = total == 0 ? 0.0 : (clicked * 100.0 / total);

            Map<String, Object> map = new HashMap<>();
            map.put("date", date);
            map.put("ctr", Math.round(ctr * 10.0) / 10.0); // 保留1位小数
            result.add(map);
        }

        result.sort(Comparator.comparing(m -> (String) m.get("date")));
        return success(result);
    }


    @GetMapping("/repeat_rate")
    public Map<String, Object> getRepeatRate() {
        String sql = "SELECT DATE(recommended_time) AS date, " +
                "COUNT(*) AS total, " +
                "COUNT(music_id) - COUNT(DISTINCT music_id) AS duplicate " +
                "FROM recommendation_log " +
                "GROUP BY DATE(recommended_time) " +
                "ORDER BY date DESC LIMIT 7";

        List<Object[]> rows = service.runCountSql(sql).getResultList();
        List<Map<String, Object>> result = new ArrayList<>();
        for (Object[] row : rows) {
            String date = String.valueOf(row[0]);
            int total = ((Number) row[1]).intValue();
            int duplicate = ((Number) row[2]).intValue();
            double rate = total == 0 ? 0.0 : (duplicate * 100.0 / total);

            Map<String, Object> map = new HashMap<>();
            map.put("date", date);
            map.put("repeat_rate", Math.round(rate * 10.0) / 10.0);
            result.add(map);
        }

        result.sort(Comparator.comparing(m -> (String) m.get("date")));
        return success(result);
    }


}
