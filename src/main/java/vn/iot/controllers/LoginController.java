package vn.iot.controllers;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import vn.iot.model.User;
import vn.iot.service.AuthService;

@WebServlet(urlPatterns = {"/", "/home", "/login", "/logout", "/error"})
public class LoginController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    public static final String COOKIE_REMEMBER = "username";
    public static final String SESSION_USER = "user";

    private final AuthService authService = new AuthService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String path = request.getServletPath();
       
        if (path == null || path.isEmpty()) {
            path = "/";
        }

        switch (path) {
            case "/login" -> handleGetLogin(request, response);
            case "/logout" -> handleLogout(request, response);
            case "/error" -> request.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(request, response);
            case "/", "/home" -> showHome(request, response);
            default -> response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void handleGetLogin(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 1. Kiểm tra nếu Session đã tồn tại người dùng đã đăng nhập
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute(SESSION_USER) != null) {
            response.sendRedirect(request.getContextPath() + "/home");
            return;
        }

        // 2. Kiểm tra Cookie (Ghi nhớ đăng nhập - Remember Me)
        Cookie[] cookies = request.getCookies();
        if (cookies != null) {
            for (Cookie cookie : cookies) {
                if (COOKIE_REMEMBER.equals(cookie.getName())) {
                    String username = cookie.getValue();
                    User user = authService.findByUsername(username);
                    if (user != null) {
                        session = request.getSession(true);
                        session.setAttribute(SESSION_USER, user);
                        response.sendRedirect(request.getContextPath() + "/home");
                        return;
                    }
                }
            }
        }

        // 3. Nếu chưa đăng nhập và không có Cookie hợp lệ -> hiển thị trang login
        request.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (!"/login".equals(request.getServletPath())) {
            response.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED);
            return;
        }

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String remember = request.getParameter("remember");
        boolean isRememberMe = "on".equals(remember) || "true".equals(remember);

        User user = authService.login(username, password);

        if (user != null) {
            // 1. Lưu thông tin người dùng vào Session
            HttpSession session = request.getSession(true);
            session.setAttribute(SESSION_USER, user);

            // 2. Tạo Cookie ghi nhớ nếu chọn "Nhớ tôi"
            if (isRememberMe) {
                Cookie cookie = new Cookie(COOKIE_REMEMBER, username);
                cookie.setMaxAge(30 * 60); // Thời gian sống 30 phút (1800 giây)
                cookie.setPath(request.getContextPath().isEmpty() ? "/" : request.getContextPath());
                response.addCookie(cookie);
            }

            response.sendRedirect(request.getContextPath() + "/home");
        } else {
            // Đăng nhập thất bại
            request.setAttribute("alert", "Tài khoản hoặc mật khẩu không chính xác.");
            request.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(request, response);
        }
    }

    private void showHome(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/views/index.jsp").forward(request, response);
    }

    private void handleLogout(HttpServletRequest request, HttpServletResponse response) throws IOException {
        // 1. Hủy Session
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }

        // 2. Xóa Cookie ghi nhớ đăng nhập
        Cookie[] cookies = request.getCookies();
        if (cookies != null) {
            for (Cookie cookie : cookies) {
                if (COOKIE_REMEMBER.equals(cookie.getName())) {
                    cookie.setMaxAge(0);
                    cookie.setPath(request.getContextPath().isEmpty() ? "/" : request.getContextPath());
                    response.addCookie(cookie);
                }
            }
        }

        response.sendRedirect(request.getContextPath() + "/login");
    }
}
