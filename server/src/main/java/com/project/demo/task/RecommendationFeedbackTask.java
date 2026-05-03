package com.project.demo.task;

import com.project.demo.entity.RecommendationLog;
import com.project.demo.service.RecommendationLogService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.List;

/**
 * 定时任务：标记用户不感兴趣的推荐记录
 */
@Slf4j
@Component
public class RecommendationFeedbackTask {

    @Autowired
    private RecommendationLogService recommendationLogService;

    // 每天执行一次
    @Scheduled(cron = "0 0 0 * * ?")        //Cron 表达式     秒 分 时 日 月 周
    public void markUninterestedRecommendations() {
        LocalDateTime deadline = LocalDateTime.now().minusDays(1);
        Timestamp timestampDeadline = Timestamp.valueOf(deadline);

        List<RecommendationLog> logs = recommendationLogService.findUnclickedBefore(timestampDeadline);

        for (RecommendationLog log : logs) {
            log.setUninterested(1);
            recommendationLogService.save(log);
        }

        log.info("已将 {} 条记录标记为不感兴趣", logs.size());
    }
}
