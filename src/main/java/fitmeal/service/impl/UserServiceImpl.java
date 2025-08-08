package fitmeal.service.impl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import fitmeal.dao.UserDao;
import fitmeal.domain.User;
import fitmeal.service.UserService;
import fitmeal.util.PasswordUtil;

@Service
public class UserServiceImpl implements UserService {
	
	@Autowired
    private UserDao userDao;

    @Override
    public User login(String email, String inputPassword) {
        User user = userDao.selectByEmail(email);
        if (user != null && PasswordUtil.checkPassword(inputPassword, user.getPassword())) {
            return user;
        }
        return null;
    }

    @Override
    public void registerUser(User user) {
        userDao.insert(user);
    }

    @Override
    public boolean isEmailDuplicate(String email) {
        return userDao.selectByEmail(email) != null;
    }
}
