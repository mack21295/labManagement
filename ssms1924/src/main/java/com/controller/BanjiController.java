package com.controller;

import com.service.BanjiService;
import com.utils.R;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/banji")
public class BanjiController {

    @Autowired
    private BanjiService banjiService;
    @GetMapping("/list")
    public R list(){
        return banjiService.list();
    }

}
