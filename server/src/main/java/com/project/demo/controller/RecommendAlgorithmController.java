package com.project.demo.controller;

import com.project.demo.entity.MusicLibrary;
import com.project.demo.entity.RecommendationLog;
import com.project.demo.service.CollaborativeFilteringService;
import com.project.demo.service.MusicLibraryService;
import com.project.demo.service.RecommendationLogService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 协同过滤推荐控制器
 */
@RestController
@RequestMapping("/recommend_algo")
public class RecommendAlgorithmController {

    @Autowired
    private CollaborativeFilteringService collaborativeFilteringService;

    @Autowired
    private MusicLibraryService musicLibraryService;

    @GetMapping("/cf")
    public List<MusicLibrary> getCFRecommendation(@RequestParam("user_id") Integer userId) {
        List<Integer> recommendedIds = collaborativeFilteringService.recommendForUser(userId, 5);
        List<MusicLibrary> list = new ArrayList<>();

        Timestamp now = new Timestamp(System.currentTimeMillis());

        if (recommendedIds.isEmpty()) {
            // 如果协同过滤没推荐出来，兜底推荐：点击量最高的音乐
            String sql = "SELECT * FROM music_library ORDER BY hits DESC LIMIT 5";
            List<MusicLibrary> fallback = musicLibraryService.runEntitySql(sql).getResultList();

            for (MusicLibrary music : fallback) {
                // 添加推荐记录
                RecommendationLog log = new RecommendationLog();
                log.setUserId(userId);
                log.setMusicId(music.getMusic_library_id());
                log.setRecommendedTime(now);
                log.setClicked(0);
                log.setUninterested(0);
                recommendationLogService.saveAndReturn(log);

                list.add(music);
            }
            return list;
        } else {
            for (Integer id : recommendedIds) {
                MusicLibrary music = musicLibraryService.findById(id);
                if (music != null) {
                    // 添加推荐记录
                    RecommendationLog log = new RecommendationLog();
                    log.setUserId(userId);
                    log.setMusicId(music.getMusic_library_id());
                    log.setRecommendedTime(now);
                    log.setClicked(0);
                    log.setUninterested(0);
                    recommendationLogService.saveAndReturn(log);

                    list.add(music);
                }
            }
            return list;
        }
    }



    //测试
//    @GetMapping("/test_add_feedback")
//    public String testAddFeedback() {
//        // 假装用户1喜欢音乐3、音乐5
//        collaborativeFilteringService.addFeedback(1, 3, 5);
//        collaborativeFilteringService.addFeedback(1, 5, 5);
//        // 假装用户2喜欢音乐3、音乐7
//        collaborativeFilteringService.addFeedback(2, 3, 5);
//        collaborativeFilteringService.addFeedback(2, 7, 5);
//
//        return "测试数据添加成功";
//    }

    @Autowired
    private RecommendationLogService recommendationLogService;

    @GetMapping("/rebuild")
    public Map<String, Object> rebuildMatrix() {
        List<Map<String, Object>> feedbacks = recommendationLogService.getAllFeedbacks();
        collaborativeFilteringService.rebuildMatrix(feedbacks);

        Map<String, Object> result = new HashMap<>();
        result.put("message", "协同过滤矩阵已刷新，共加载了 " + feedbacks.size() + " 条点击数据！");
        return result;
    }

}
