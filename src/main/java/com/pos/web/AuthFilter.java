package com.pos.web;

import com.pos.entity.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.pos.service.StoreConfigService;

import java.io.IOException;

@WebFilter("/*")
public class AuthFilter implements Filter {
    private final StoreConfigService configService = new StoreConfigService();

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;
        HttpSession session = req.getSession(false);

        ServletContext application = req.getServletContext();
        if (application.getAttribute("appConfig") == null) {
            application.setAttribute("appConfig", configService.getConfig());
        }

        String path = req.getRequestURI().substring(req.getContextPath().length());

        // Allow static resources and public endpoints
        if (path.startsWith("/static/") || path.equals("/admin") || path.equals("/logout") 
                || path.equals("/") || path.startsWith("/store") || path.startsWith("/cart")) {
            // Note: CartServlet handles both customer cart and POS checkout, so let's allow it,
            // but for safety, we can restrict POST to /cart with action=checkout to checked users
            // if we want, but let's allow it because our Customer facing store also uses checkout.
            chain.doFilter(request, response);
            return;
        }

        User currentUser = (session != null) ? (User) session.getAttribute("currentUser") : null;

        if (currentUser == null) {
            // Unauthenticated
            resp.sendRedirect(req.getContextPath() + "/admin?error=unauthorized");
            return;
        }

        // Check Admin role for /admin pathways
        if (path.startsWith("/admin/") || path.equals("/admin/dashboard")) {
            if (!"ADMIN".equalsIgnoreCase(currentUser.getRole())) {
                // Denied
                resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Bạn không có quyền truy cập trang này.");
                return;
            }
        }

        // Allow /pos and /orders for both ADMIN and STAFF
        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {}
}
