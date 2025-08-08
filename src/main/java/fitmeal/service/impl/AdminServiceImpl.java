package fitmeal.service.impl;

import java.util.Collection;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import fitmeal.dao.ContactDao;
import fitmeal.dao.HealthCommunityDao;
import fitmeal.dao.UserDao;
import fitmeal.domain.Contact;
import fitmeal.domain.User;
import fitmeal.dto.CommunityReportDTO;
import fitmeal.service.AdminService;

@Service
public class AdminServiceImpl implements AdminService {

    @Autowired
    private UserDao userDao;

    @Autowired
    private HealthCommunityDao healthCommunityDao;

    @Autowired
    private ContactDao contactDao;

    @Override
    public Collection<User> getAllUsers() {
        return userDao.selectAll();
    }

    @Override
    public List<CommunityReportDTO> getAllReports() {
        return healthCommunityDao.findAllReports();
    }

    @Override
    public List<Contact> getAllContacts() {
        return contactDao.findAllContacts();
    }

    @Override
    public Contact getContactById(Long id) {
        return contactDao.findContactById(id);
    }
}