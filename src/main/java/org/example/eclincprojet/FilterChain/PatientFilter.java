package org.example.eclincprojet.FilterChain;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.eclincprojet.entity.Users;
import org.example.eclincprojet.enumeration.Role;

import java.io.IOException;

@WebFilter("/patient/*")
public class PatientFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;
        HttpSession session = req.getSession(false);

        Users user = (Users) req.getSession().getAttribute("user");

        if (user != null && user.getRole() == Role.PATIENT) {
            chain.doFilter(request, response);
        } else {
            res.sendRedirect(req.getContextPath() + "/auth");
        }
    }
}