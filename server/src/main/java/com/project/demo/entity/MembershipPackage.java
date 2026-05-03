package com.project.demo.entity;

import java.sql.Date;
import java.sql.Timestamp;
import com.project.demo.entity.base.BaseEntity;
import java.io.Serializable;
import lombok.*;
import javax.persistence.*;


/**
 *会员套餐：(MembershipPackage)表实体类
 *
 */
@Setter
@Getter
@Entity(name = "MembershipPackage")
public class MembershipPackage implements Serializable {

    //MembershipPackage编号
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "membership_package_id")
    private Integer membership_package_id;
    // 套餐名称
    @Basic
    private String package_name;
    // 价格
    @Basic
    private Integer price;
    // 详情
    @Basic
    private String details;
    // 点击数
    @Basic
    private Integer hits;

    // 更新时间
    @Basic
    private Timestamp update_time;

    // 创建时间
    @Basic
    private Timestamp create_time;

}
