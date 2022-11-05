package com.campus.mapper;

import com.campus.entity.Account;
import org.springframework.data.elasticsearch.repository.ElasticsearchRepository;
import org.springframework.stereotype.Repository;

@Repository("accountMapper")
public interface AccountMapper extends ElasticsearchRepository<Account, String> {
}