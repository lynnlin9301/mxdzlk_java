package com.mxdzlk;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * Spring Boot 应用程序主启动类
 * 
 * @author mxdzlk
 * @version 1.0.0
 */
@SpringBootApplication
public class MxdzlkApplication {

    public static void main(String[] args) {
        SpringApplication.run(MxdzlkApplication.class, args);
        System.out.println("========================================");
        System.out.println("应用程序启动成功！");
        System.out.println("访问地址: http://localhost:8080/api");
        System.out.println("API文档: http://localhost:8080/api/swagger-ui.html");
        System.out.println("H2控制台: http://localhost:8080/api/h2-console");
        System.out.println("========================================");
    }
}