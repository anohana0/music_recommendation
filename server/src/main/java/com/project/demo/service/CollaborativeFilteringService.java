package com.project.demo.service;

import org.springframework.stereotype.Service;

import java.util.*;

@Service
public class CollaborativeFilteringService {

    // 用户-音乐 喜好矩阵（user_id -> (music_id -> score)）
    private final Map<Integer, Map<Integer, Integer>> userMusicMatrix = new HashMap<>();

    // 添加用户对某音乐的评分（或点击行为）
    public void addFeedback(int userId, int musicId, int score) {
        userMusicMatrix.putIfAbsent(userId, new HashMap<>());
        userMusicMatrix.get(userId).put(musicId, score);
    }

    // 基于用户的协同过滤推荐，计算目标用户与其他用户的相似度，根据相似用户未听过的音乐加权得分生成推荐列表
    public List<Integer> recommendForUser(int userId, int topN) {
        if (!userMusicMatrix.containsKey(userId)) return new ArrayList<>();

        Map<Integer, Integer> targetUserRatings = userMusicMatrix.get(userId);
        Map<Integer, Double> similarityScores = new HashMap<>();

        for (Map.Entry<Integer, Map<Integer, Integer>> entry : userMusicMatrix.entrySet()) {
            int otherUserId = entry.getKey();
            if (otherUserId == userId) continue;

            double sim = cosineSimilarity(targetUserRatings, entry.getValue());
            similarityScores.put(otherUserId, sim);
        }

        // 基于共同点击过的音乐计算余弦相似度
        Map<Integer, Double> scores = new HashMap<>();
        for (Map.Entry<Integer, Double> simEntry : similarityScores.entrySet()) {
            int otherUserId = simEntry.getKey();
            double simScore = simEntry.getValue();
            Map<Integer, Integer> otherRatings = userMusicMatrix.get(otherUserId);

            for (Map.Entry<Integer, Integer> rating : otherRatings.entrySet()) {
                int musicId = rating.getKey();
                if (targetUserRatings.containsKey(musicId)) continue;

                scores.put(musicId, scores.getOrDefault(musicId, 0.0) + simScore * rating.getValue());
            }
        }

        List<Integer> recommended = new ArrayList<>();
        scores.entrySet()
                .stream()
                .sorted((a, b) -> Double.compare(b.getValue(), a.getValue()))
                .limit(topN)
                .forEach(entry -> recommended.add(entry.getKey()));
        return recommended;

    }

    // 计算两个评分向量的余弦相似度
    private double cosineSimilarity(Map<Integer, Integer> a, Map<Integer, Integer> b) {
        Set<Integer> common = new HashSet<>(a.keySet());
        common.retainAll(b.keySet());

        if (common.isEmpty()) return 0.0;

        double dot = 0, normA = 0, normB = 0;
        for (int k : common) {
            dot += a.get(k) * b.get(k);
        }
        for (int v : a.values()) normA += v * v;
        for (int v : b.values()) normB += v * v;

        return dot / (Math.sqrt(normA) * Math.sqrt(normB));
    }

    public void rebuildMatrix(List<Map<String, Object>> feedbacks) {
        userMusicMatrix.clear(); // 清空旧的矩阵
        for (Map<String, Object> feedback : feedbacks) {
            Integer userId = (Integer) feedback.get("user_id");
            Integer musicId = (Integer) feedback.get("music_id");
            Integer clicked = (Integer) feedback.get("clicked");

            // 只有点击过的才算有效
            if (clicked != null && clicked == 1) {
                addFeedback(userId, musicId, 1);
            }
        }
    }

}
