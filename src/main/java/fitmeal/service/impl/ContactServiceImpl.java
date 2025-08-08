package fitmeal.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import fitmeal.dao.ContactDao;
import fitmeal.domain.Contact;
import fitmeal.service.ContactService;

@Service
public class ContactServiceImpl implements ContactService {
	
	@Autowired
    private ContactDao contactDao;

    @Override
    public void sendContact(Contact contact) {
        contactDao.insertContact(contact);
    }

    @Override
    public List<Contact> getContactsByNameAndEmail(String name, String email) {
        return contactDao.findContactsByNameAndEmail(name, email);
    }

    @Override
    public Contact getContactById(Long id) {
        return contactDao.findContactById(id);
    }

    @Override
    public List<Contact> getAllContacts() {
        return contactDao.findAllContacts();
    }
}
