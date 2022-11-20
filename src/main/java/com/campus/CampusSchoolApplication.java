package com.campus;

import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.scheduling.annotation.EnableScheduling;

/**
 * @author Alaskaboo
 */
@SpringBootApplication
@Slf4j
@EnableScheduling
public class CampusSchoolApplication {

    public static void main(String[] args) {
        SpringApplication.run(CampusSchoolApplication.class, args);
        log.info("项目启动成功....");
    }

}
