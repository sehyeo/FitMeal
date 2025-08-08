package fitmeal.servlet;

import java.io.IOException;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebFilter(urlPatterns = {"/mypage/*", "/health-community", "/health-community-form", "/health-report", 
						  "/diet-report", "/diet-form", "/plan-setting", "/statistics", "/diet-share/*", "/diet-share-detail/*", "/diet-share-write/*",
						  "/health-teaching", "/health-teaching-detail/*", "/health-community-detail/*"})
public class LoginCheckFilter implements Filter {
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("loginUser") == null) {
            HttpServletResponse res = (HttpServletResponse) response;
            res.sendRedirect("/login?msg=needLogin");
            return;
        }

        chain.doFilter(request, response);
    }
}
