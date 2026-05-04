package com.homeservices.audio.config;

import io.swagger.v3.oas.models.OpenAPI;
import io.swagger.v3.oas.models.info.Info;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class SwaggerConfig {

    @Value("${app.version}")
    String appVersion;

    @Bean
    public OpenAPI registrationOpenAPI() {
        return new OpenAPI()
                .info(
                        new Info()
                                .title("Home Services Rest API")
                                .description("This is a REST API reference for the Home Services")
                                .version(appVersion));
    }
}
