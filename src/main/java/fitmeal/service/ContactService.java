package fitmeal.service;

import java.util.List;

import fitmeal.domain.Contact;

public interface ContactService {

    // 문의 등록
    public void sendContact(Contact contact);

    // 특정 유저의 문의 내역 조회
    public List<Contact> getContactsByNameAndEmail(String name, String email);

    // 특정 문의 상세 조회
    public Contact getContactById(Long id);

    // 모든 문의 목록 조회
    public List<Contact> getAllContacts();
}
