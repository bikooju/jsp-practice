package com.example.jsp_practice;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.builder.SpringApplicationBuilder;
import org.springframework.boot.web.servlet.support.SpringBootServletInitializer;

@SpringBootApplication
public class JspPracitceApplication extends SpringBootServletInitializer { // SpringBootServletInitializer 상속: War 파일로 배포할 때 필요

	@Override
	protected SpringApplicationBuilder configure(SpringApplicationBuilder application) {
		return application.sources(JspPracitceApplication.class);
	}

	public static void main(String[] args) {
		SpringApplication.run(JspPracitceApplication.class, args);
	}

}
