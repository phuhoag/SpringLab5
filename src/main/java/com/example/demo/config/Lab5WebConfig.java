package com.example.demo.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.view.InternalResourceViewResolver;

@Configuration
public class Lab5WebConfig {

    @Bean
    public InternalResourceViewResolver lab5ViewResolver() {
        InternalResourceViewResolver resolver = new InternalResourceViewResolver();
        resolver.setPrefix("/WEB-INF/lab5/");
        resolver.setSuffix(".jsp");
        resolver.setOrder(2);
        return resolver;
    }
}