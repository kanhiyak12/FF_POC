package com.homeservices.audio.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.WebSecurityCustomizer;
import org.springframework.security.web.SecurityFilterChain;

import static org.springframework.security.config.Customizer.withDefaults;

@Configuration
public class SecurityConfiguration {

    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
        http.authorizeHttpRequests(authz -> authz.anyRequest().permitAll()).httpBasic(withDefaults());
        return http.build();
    }

    @Bean
    public WebSecurityCustomizer webSecurityCustomizer() {
        return web ->
                web.ignoring()
                        .requestMatchers(
                                "/register/**",
                                "/reset-password/**",
                                "/api/company/**",
                                "/swagger-ui/**",
                                "/api/user/**",
                                "/audio-stream",
                                "/audio-stream/**",
                                "/api/lead/**",
                                "/api/master",
                                "/api/library/**",
                                "/api/support/**",
                                "/audio/**",
                                "/api/torchAudio/**");
    }
}
