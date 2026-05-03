package com.project.demo.service;

import com.project.demo.entity.RecommendationLog;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import javax.annotation.PostConstruct;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import java.util.List;

/**
 * 系统启动时，加载历史推荐数据，初始化协同过滤矩阵
 */
@Component
public class RecommendationDataLoader {

    @PersistenceContext
    private EntityManager entityManager;

    @Autowired
    private CollaborativeFilteringService collaborativeFilteringService;

    @PostConstruct
    public void init() {
        String sql = "SELECT * FROM recommendation_log WHERE clicked = 1";
        Query query = entityManager.createNativeQuery(sql, RecommendationLog.class);
        List<RecommendationLog> logs = query.getResultList();

        for (RecommendationLog log : logs) {
            collaborativeFilteringService.addFeedback(log.getUserId(), log.getMusicId(), 1);
        }

        System.out.println("[协同过滤] 历史推荐数据加载完毕，共加载 " + logs.size() + " 条记录！");
    }


}
