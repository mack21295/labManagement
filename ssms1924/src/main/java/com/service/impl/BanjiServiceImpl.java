package com.service.impl;

import com.dao.BanjiMapper;
import com.entity.BanjiEntity;
import com.service.BanjiService;
import com.utils.R;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class BanjiServiceImpl implements BanjiService {
    @Autowired
    private BanjiMapper banjiMapper;
    @Override
    public R list() {
        List<BanjiEntity> list = banjiMapper.selectList(null);
        return R.ok().put("data", list);
    }
}
