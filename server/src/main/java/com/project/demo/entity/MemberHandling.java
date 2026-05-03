package com.project.demo.entity;

import java.sql.Date;
import java.sql.Timestamp;
import com.project.demo.entity.base.BaseEntity;
import java.io.Serializable;
import lombok.*;
import javax.persistence.*;


/**
 *会员办理：(MemberHandling)表实体类
 *
 */
@Setter
@Getter
@Entity(name = "MemberHandling")
public class MemberHandling implements Serializable {

    //MemberHandling编号
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "member_handling_id")
    private Integer member_handling_id;
    // 套餐名称
    @Basic
    private String package_name;
    // 价格
    @Basic
    private String price;
    // 用户
    @Basic
    private Integer user;
    // 会员账号
    @Basic
    private String member_account;
    // 初始密码
    @Basic
    private String initial_password;
    // 生效日期
    @Basic
    private String effective_date;
    // 到期日期
    @Basic
    private String due_date;
    // 联系电话
    @Basic
    private String contact_number;
    // 支付状态
    @Basic
    private String pay_state;

    // 支付类型: 微信、支付宝、网银
    @Basic
    private String pay_type;

    // 更新时间
    @Basic
    private Timestamp update_time;

    // 创建时间
    @Basic
    private Timestamp create_time;

}
