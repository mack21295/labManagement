package com.task;

import com.service.ShiyanshixinxiService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;
import java.util.Date;

/**
 * 实验室预约超时检查定时任务
 */
@Component
public class LabReservationTimeoutTask {
    
    @Autowired
    private ShiyanshixinxiService shiyanshixinxiService;
    
    /**
     * 每小时执行一次检查，查找超过添加日期一天的预约并改为空闲状态
     */
    @Scheduled(fixedRate = 3600000) // 每小时执行一次 (3600000毫秒)
    public void checkAndSetTimeoutLabToIdle() {
        try {
            System.out.println("开始执行实验室超时检查任务: " + new Date());
            shiyanshixinxiService.checkAndSetTimeoutLabToIdle();
            System.out.println("实验室超时检查任务完成: " + new Date());
        } catch (Exception e) {
            System.err.println("执行实验室超时检查任务时出错: " + e.getMessage());
            e.printStackTrace();
        }
    }
}
