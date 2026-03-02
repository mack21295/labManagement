package com.service.impl;

import com.dao.YudingshiyanshiDao;
import com.entity.YudingshiyanshiEntity;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.utils.PageUtils;
import com.utils.Query;


import com.dao.ShiyanshixinxiDao;
import com.entity.ShiyanshixinxiEntity;
import com.service.ShiyanshixinxiService;
import com.entity.vo.ShiyanshixinxiVO;
import com.entity.view.ShiyanshixinxiView;

@Service("shiyanshixinxiService")
public class ShiyanshixinxiServiceImpl extends ServiceImpl<ShiyanshixinxiDao, ShiyanshixinxiEntity> implements ShiyanshixinxiService {

	@Autowired
	private ShiyanshixinxiDao shiyanshixinxiDao;
	@Autowired
	private YudingshiyanshiDao yudingshiyanshiDao;
	@Override
	public void checkAndSetTimeoutLabToIdle() {
		Date now = new Date();
		long oneDayAgo = now.getTime() - (24 * 60 * 60 * 1000); // 24小时前的时间戳
		Date oneDayAgoDate = new Date(oneDayAgo);
		// 构建查询条件：查找ID小于24小时前时间戳且状态不是"空闲"的记录
		List<ShiyanshixinxiEntity> timeoutLabs = shiyanshixinxiDao.selectByDate(oneDayAgoDate);
		List<YudingshiyanshiEntity> timeoutYudingshiyanshis = yudingshiyanshiDao.selectByDate(oneDayAgoDate);
		for (YudingshiyanshiEntity timeoutYudingshiyanshi : timeoutYudingshiyanshis) {
			timeoutYudingshiyanshi.setShiyanshizhuangtai("空闲");
			yudingshiyanshiDao.updateById(timeoutYudingshiyanshi);
		}
		// 更新超时实验室的状态为空闲
		for (ShiyanshixinxiEntity lab : timeoutLabs) {
			lab.setShiyanshizhuangtai("空闲");

			this.updateById(lab);
		}

		if (!timeoutLabs.isEmpty()) {
			System.out.println("更新了 " + timeoutLabs.size() + " 个实验室状态为空闲");
		}
	}
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<ShiyanshixinxiEntity> page = this.selectPage(
                new Query<ShiyanshixinxiEntity>(params).getPage(),
                new EntityWrapper<ShiyanshixinxiEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<ShiyanshixinxiEntity> wrapper) {
		  Page<ShiyanshixinxiView> page =new Query<ShiyanshixinxiView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
    @Override
	public List<ShiyanshixinxiVO> selectListVO(Wrapper<ShiyanshixinxiEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public ShiyanshixinxiVO selectVO(Wrapper<ShiyanshixinxiEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<ShiyanshixinxiView> selectListView(Wrapper<ShiyanshixinxiEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public ShiyanshixinxiView selectView(Wrapper<ShiyanshixinxiEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}

}
