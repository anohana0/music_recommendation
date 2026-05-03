
package com.project.demo.entity;

import lombok.*;

import javax.persistence.*;
import java.io.Serializable;
import java.sql.Timestamp;

/**
 * 推荐记录表 (RecommendationLog)
 */
@Setter
@Getter
@Entity
@Table(name = "recommendation_log")
public class RecommendationLog implements Serializable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @Column(name = "user_id")
    private Integer userId;

    @Column(name = "music_id")
    private Integer musicId;

    @Column(name = "recommended_time")
    private Timestamp recommendedTime;

    @Column(name = "clicked")
    private Integer clicked; // 0 = 没点，1 = 点了


    @Column(name = "uninterested")
    private Integer uninterested;  // 0=默认，1=不感兴趣

}
