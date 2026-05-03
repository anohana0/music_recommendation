package com.project.demo.entity;

import java.sql.Date;
import java.sql.Timestamp;
import com.project.demo.entity.base.BaseEntity;
import java.io.Serializable;
import lombok.*;
import javax.persistence.*;


/**
 *会员乐库：(MemberMusicLibrary)表实体类
 *
 */
@Setter
@Getter
@Entity(name = "MemberMusicLibrary")
public class MemberMusicLibrary implements Serializable {

    //MemberMusicLibrary编号
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "member_music_library_id")
    private Integer member_music_library_id;
    // 音乐名称
    @Basic
    private String music_name;
    // 歌手
    @Basic
    private String singer;
    // 音频
    @Basic
    private String audio_frequency;
    // 发行日期
    @Basic
    private Timestamp issue_date;
    // 音乐类别
    @Basic
    private String music_category;
    // 封面
    @Basic
    private String cover;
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
