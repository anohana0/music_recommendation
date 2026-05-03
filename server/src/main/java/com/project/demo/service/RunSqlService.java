package com.project.demo.service;

import org.springframework.stereotype.Service;

import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import java.util.List;
import java.util.Map;

@Service
public class RunSqlService {

    @PersistenceContext
    private EntityManager entityManager;

    /**
     * 执行原生 SQL 查询并返回 List<Map<String,Object>>
     */
    public List<Map<String, Object>> query(String sql) {
        Query nativeQuery = entityManager.createNativeQuery(sql);
        nativeQuery.unwrap(org.hibernate.query.NativeQuery.class)
                .setResultTransformer(org.hibernate.transform.AliasToEntityMapResultTransformer.INSTANCE);
        return nativeQuery.getResultList();
    }
}
