package com.mars.deploy;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.scheduling.annotation.EnableAsync;
import org.springframework.scheduling.annotation.EnableScheduling;

/**
 * 启动类
 */
@EnableAsync
@EnableScheduling
@SpringBootApplication
@MapperScan("com.mars.deploy.mapper")
public class MarsDeployApplication {
    public static void main(String[] args) {
        SpringApplication.run(MarsDeployApplication.class, args);
    }
}
