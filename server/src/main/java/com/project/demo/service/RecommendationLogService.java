
package com.project.demo.service;

import com.project.demo.entity.RecommendationLog;
import com.project.demo.service.base.BaseService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.project.demo.dao.RecommendationLogRepository;

/**
 * 推荐记录表服务接口 (RecommendationLogService)
 */
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.sql.Timestamp;
import java.util.Map;

@Service
public class RecommendationLogService extends BaseService<RecommendationLog> {

    @PersistenceContext
    private EntityManager entityManager;
    @Autowired
    private RecommendationLogRepository repository;
//    public void insertNative(RecommendationLog log) {
//        entityManager.persist(log);
//    }

    public List<RecommendationLog> findAllByUserIdAndMusicId(Integer userId, Integer musicId) {
        String sql = "SELECT * FROM recommendation_log WHERE user_id = ? AND music_id = ?";
        Query query = entityManager.createNativeQuery(sql, RecommendationLog.class);
        query.setParameter(1, userId);
        query.setParameter(2, musicId);
        return query.getResultList();
    }

    public List<RecommendationLog> findUnclickedBefore(Timestamp beforeTime) {
        String sql = "SELECT * FROM recommendation_log WHERE clicked = 0 AND uninterested = 0 AND recommended_time < ?";
        Query query = entityManager.createNativeQuery(sql, RecommendationLog.class);
        query.setParameter(1, beforeTime);
        return query.getResultList();
    }

    public List<Map<String, Object>> getAllFeedbacks() {
        String sql = "SELECT user_id, music_id, clicked FROM recommendation_log";
        Query query = entityManager.createNativeQuery(sql);

        List<Object[]> rows = query.getResultList();
        List<Map<String, Object>> feedbacks = new ArrayList<>();

        for (Object[] row : rows) {
            Map<String, Object> map = new HashMap<>();
            map.put("user_id", ((Number) row[0]).intValue());
            map.put("music_id", ((Number) row[1]).intValue());
            map.put("clicked", ((Number) row[2]).intValue());
            feedbacks.add(map);
        }
        return feedbacks;
    }
    public RecommendationLog saveAndReturn(RecommendationLog log) {
        return repository.save(log);
    }



}
