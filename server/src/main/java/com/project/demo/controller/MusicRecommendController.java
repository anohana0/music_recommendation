
package com.project.demo.controller;

import com.project.demo.entity.MusicLibrary;
import com.project.demo.entity.RecommendationLog;
import com.project.demo.service.CollaborativeFilteringService;
import com.project.demo.service.MusicLibraryService;
import com.project.demo.service.RecommendationLogService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import javax.persistence.Query;
import javax.transaction.Transactional;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.*;
import java.util.stream.Collectors;

/**
 * 推荐音乐控制器
 */
@RestController
@RequestMapping("/recommend")
public class MusicRecommendController {

    @Autowired
    private MusicLibraryService musicLibraryService;

    @Autowired
    private RecommendationLogService recommendationLogService;

    /**
     * 推荐音乐接口：推荐热门点击的音乐
     */
    @GetMapping("/music")
    @Transactional
    public List<MusicLibrary> recommendMusic(@RequestParam("user_id") Integer userId) {
        // 1. 先尝试用协同过滤推荐
        List<Integer> recommendedMusicIds = collaborativeFilteringService.recommendForUser(userId, 5);

        List<MusicLibrary> musicList = new ArrayList<>();

        if (!recommendedMusicIds.isEmpty()) {
            // 根据推荐的 music_id 查 MusicLibrary
            for (Integer musicId : recommendedMusicIds) {
                MusicLibrary music = musicLibraryService.findById(musicId);
                if (music != null) {
                    musicList.add(music);
                }
            }
        }

        // 2. 如果协同过滤推荐不够5首，补热门歌曲
        if (musicList.size() < 5) {
            int needMore = 5 - musicList.size();
            String sql = "SELECT * FROM music_library WHERE music_library_id NOT IN (" +
                    (musicList.isEmpty() ? "0" : musicList.stream().map(m -> m.getMusic_library_id().toString()).collect(Collectors.joining(",")))
                    + ") ORDER BY hits DESC LIMIT " + needMore;
            List<MusicLibrary> hotList = musicLibraryService.runEntitySql(sql).getResultList();
            musicList.addAll(hotList);
        }

        // 3. 把推荐记录写入 recommendation_log 表
        for (MusicLibrary music : musicList) {
            RecommendationLog log = new RecommendationLog();
            log.setUserId(userId);
            log.setMusicId(music.getMusic_library_id());
            log.setRecommendedTime(new Timestamp(System.currentTimeMillis()));
            log.setClicked(0);
            log.setUninterested(0);

//            recommendationLogService.insertNative(log);
            recommendationLogService.saveAndReturn(log);

        }
        System.out.println("[推荐模块] 使用协同过滤推荐用户ID：" + userId);


        return musicList;
    }


    @Autowired
    private CollaborativeFilteringService collaborativeFilteringService;

    @GetMapping("/click")
    public Map<String, Object> clickRecommendation(
            @RequestParam("user_id") Integer userId,
            @RequestParam("music_id") Integer musicId
    ) {
        List<RecommendationLog> logs = recommendationLogService.findAllByUserIdAndMusicId(userId, musicId);

        if (!logs.isEmpty()) {
            RecommendationLog log = logs.get(0);
            log.setClicked(1); // 设置为已点击
            recommendationLogService.save(log);

            //  把点击记录同步到协同过滤服务
            collaborativeFilteringService.addFeedback(userId, musicId, 1);
        }
        Map<String, Object> result = new HashMap<>();
        result.put("result", 1);
        return result;
    }



}
