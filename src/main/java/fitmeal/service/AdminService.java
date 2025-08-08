package fitmeal.service;

import java.util.Collection;
import java.util.List;

import fitmeal.domain.Contact;
import fitmeal.domain.User;
import fitmeal.dto.CommunityReportDTO;

public interface AdminService {

    // 가입한 사용자 목록
    public Collection<User> getAllUsers();

    // 커뮤니티 신고 내역
    public List<CommunityReportDTO> getAllReports();

    // 전체 문의 목록
    public List<Contact> getAllContacts();

    // 문의 상세
    public Contact getContactById(Long id);
}