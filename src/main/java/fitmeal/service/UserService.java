package fitmeal.service;

import fitmeal.domain.User;

public interface UserService {

    // 로그인
    public User login(String email, String inputPassword);

    // 회원가입
    public void registerUser(User user);

    // 이메일 중복 확인
    public boolean isEmailDuplicate(String email);
}