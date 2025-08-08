package fitmeal.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import fitmeal.dao.TeachingDao;
import fitmeal.domain.TeachingPost;
import fitmeal.dto.TeachingFormDTO;
import fitmeal.service.TeachingService;

@Service
public class TeachingServiceImpl implements TeachingService {
	
	@Autowired
    private TeachingDao teachingDao;

    @Override
    public List<TeachingPost> getAllTeachingPosts() {
        return teachingDao.findAll();
    }

    @Override
    public TeachingPost getTeachingDetailWithViewCount(Long id) {
        teachingDao.increaseViewCount(id);
        return teachingDao.findById(id);
    }

    @Override
    public TeachingPost getTeachingById(Long id) {
        return teachingDao.findById(id);
    }

    @Override
    public boolean hasUserJoined(Long teachingId, Long userId) {
        return teachingDao.hasJoined(teachingId, userId);
    }

    @Override
    public void joinTeaching(Long teachingId, Long userId, String title) {
        teachingDao.joinTeaching(teachingId, userId, title);
    }

    @Override
    public void saveTeaching(TeachingFormDTO form) {
        teachingDao.saveTeaching(form);
    }
}
