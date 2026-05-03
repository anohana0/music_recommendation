package com.project.demo.entity;

import java.sql.Date;
import java.sql.Timestamp;
import com.project.demo.entity.base.BaseEntity;
import java.io.Serializable;
import lombok.*;
import javax.persistence.*;


/**
 *歌手管理：(SingerManagement)表实体类
 *
 */
@Setter
@Getter
@Entity(name = "SingerManagement")
public class SingerManagement implements Serializable {

    //SingerManagement编号
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "singer_management_id")
    private Integer singer_management_id;
    // 歌手
    @Basic
    private String singer;

    // 更新时间
    @Basic
    private Timestamp update_time;

    // 创建时间
    @Basic
    private Timestamp create_time;

}
