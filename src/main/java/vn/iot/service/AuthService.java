package vn.iot.service;

import vn.iot.dao.UserDAO;
import vn.iot.model.User;

public class AuthService {
    private final UserDAO userDAO = new UserDAO();

    public User login(String username, String password) {
        if (username == null || password == null) {
            return null;
        }
        return userDAO.checkLogin(username, password);
    }

    public User findByUsername(String username) {
        if (username == null || username.trim().isEmpty()) {
            return null;
        }
        return userDAO.findByUsername(username);
    }
}
