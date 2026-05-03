package com.project.demo.entity;

import java.sql.Date;
import java.sql.Timestamp;
import com.project.demo.entity.base.BaseEntity;
import java.io.Serializable;
import lombok.*;
import javax.persistence.*;


/**
 *会员：(Member)表实体类
 *
 */
@Setter
@Getter
@Entity(name = "Member")
public class Member implements Serializable {

    //Member编号
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "member_id")
    private Integer member_id;
    // 到期时间
    @Basic
    private String expiration_time;
    // 会员类型
    @Basic
    private String membership_type;
    // 用户编号
    @Id
    @Column(name = "user_id")
    private Integer userId;

    // 更新时间
    @Basic
    private Timestamp update_time;

    // 创建时间
    @Basic
    private Timestamp create_time;

}
