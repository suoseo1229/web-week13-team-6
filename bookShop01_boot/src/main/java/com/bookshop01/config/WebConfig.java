
package com.bookshop01.config;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.HandlerInterceptor;
import org.springframework.web.servlet.config.annotation.*;

import com.bookshop01.common.interceptor.ViewNameInterceptor;

@Configuration
public class WebConfig implements WebMvcConfigurer {

    @Override
    public void addInterceptors(InterceptorRegistry registry) {

        registry.addInterceptor(new ViewNameInterceptor())
                .addPathPatterns("/*/*.do", "/*/*/*.do");

        // 로그인 여부 확인
        registry.addInterceptor(new HandlerInterceptor() {

            @Override
            public boolean preHandle(HttpServletRequest request,
                    HttpServletResponse response,
                    Object handler) throws Exception {

                HttpSession session = request.getSession(false);

                if (session == null
                        || !Boolean.TRUE.equals(session.getAttribute("isLogOn"))
                        || session.getAttribute("memberInfo") == null) {

                    response.sendRedirect(request.getContextPath()
                            + "/member/loginForm.do");

                    return false;
                }

                return true;
            }

        }).addPathPatterns("/cart/**", "/mypage/**", "/order/**");
    }

    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        registry.addResourceHandler("/resources/**")
                .addResourceLocations("/resources/");
    }

    @Override
    public void addViewControllers(ViewControllerRegistry registry) {
        registry.addRedirectViewController("/", "/main/main.do");
    }
}
