package com.project.demo.entity;

import java.sql.Date;
import java.sql.Timestamp;
import com.project.demo.entity.base.BaseEntity;
import java.io.Serializable;
import lombok.*;
import javax.persistence.*;


/**
 *音乐库：(MusicLibrary)表实体类
 *
 */
@Setter
@Getter
@Entity(name = "MusicLibrary")
public class MusicLibrary implements Serializable {

    //MusicLibrary编号
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "music_library_id")
    private Integer music_library_id;
    // 音乐名称
    @Basic
    private String music_name;
    // 封面
    @Basic
    private String cover;
    // 音乐类别
    @Basic
    private String music_category;
    // 歌手
    @Basic
    private String singer;
    // 音频
    @Basic
    private String audio_frequency;
    // 发行日期
    @Basic
    private Timestamp issue_date;
    // 详情
    @Basic
    private String details;
    // 点击数
    @Basic
    private Integer hits;
    // 点赞数
    @Basic
    private Integer praise_len;

    // 更新时间
    @Basic
    private Timestamp update_time;

    // 创建时间
    @Basic
    private Timestamp create_time;

}
