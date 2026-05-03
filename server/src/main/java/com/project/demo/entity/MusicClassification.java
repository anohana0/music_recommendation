package com.project.demo.entity;

import java.sql.Date;
import java.sql.Timestamp;
import com.project.demo.entity.base.BaseEntity;
import java.io.Serializable;
import lombok.*;
import javax.persistence.*;


/**
 *音乐分类：(MusicClassification)表实体类
 *
 */
@Setter
@Getter
@Entity(name = "MusicClassification")
public class MusicClassification implements Serializable {

    //MusicClassification编号
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "music_classification_id")
    private Integer music_classification_id;
    // 音乐类别
    @Basic
    private String music_category;

    // 更新时间
    @Basic
    private Timestamp update_time;

    // 创建时间
    @Basic
    private Timestamp create_time;

}
