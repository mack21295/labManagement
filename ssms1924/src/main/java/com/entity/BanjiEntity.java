package com.entity;

import com.baomidou.mybatisplus.annotations.TableId;
import com.baomidou.mybatisplus.annotations.TableName;
import com.baomidou.mybatisplus.enums.IdType;

import java.io.Serializable;

@TableName("banji")
public class BanjiEntity implements Serializable {
    private static final long serialVersionUID = 1L;
    @TableId(type = IdType.AUTO)
    private Integer banjiid;
    private String banjimingcheng;

    public Integer getBanjiid() {
        return banjiid;
    }

    public void setBanjiid(Integer banjiid) {
        this.banjiid = banjiid;
    }

    public String getBanjimingcheng() {
        return banjimingcheng;
    }

    public void setBanjimingcheng(String banjimingcheng) {
        this.banjimingcheng = banjimingcheng;
    }
}
