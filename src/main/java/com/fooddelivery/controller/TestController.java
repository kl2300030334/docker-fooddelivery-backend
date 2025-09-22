package com.fooddelivery.controller;

import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("api/test")
@CrossOrigin(origins = "http://localhost:3000", allowCredentials = "true")
public class TestController {

    @GetMapping("ping")
    public String ping() {
        return "Backend is running!";
    }
}
