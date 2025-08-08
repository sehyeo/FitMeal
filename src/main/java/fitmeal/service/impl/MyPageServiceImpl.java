package fitmeal.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import fitmeal.dao.ContactDao;
import fitmeal.dao.DietDao;
import fitmeal.dao.HealthCommunityDao;
import fitmeal.dao.TeachingDao;
import fitmeal.dao.UserDao;
import fitmeal.domain.Contact;
import fitmeal.domain.TeachingPost;
import fitmeal.domain.User;
import fitmeal.dto.DietCommentDTO;
import fitmeal.dto.DietPostDTO;
import fitmeal.dto.ParticipatedTeachingDTO;
import fitmeal.dto.SavedPostDTO;
import fitmeal.service.MyPageService;

@Service
public class MyPageServiceImpl implements MyPageService {
	
	@Autowired
    private UserDao userDao;
    
    @Autowired
    private TeachingDao teachingDao;
    
    @Autowired
    private HealthCommunityDao healthCommunityDao;
    
    @Autowired
    private ContactDao contactDao;
    
    @Autowired
    private DietDao dietDao;

    @Override
    public User getUserByEmail(String email) {
        return userDao.selectByEmail(email);
    }

    @Override
    public void updateUser(User user) {
        userDao.update(user);
    }

    @Override
    public List<ParticipatedTeachingDTO> getJoinedTeachings(Long userId) {
        return teachingDao.findParticipatedTeachingsByUserId(userId);
    }

    @Override
    public TeachingPost getJoinedTeachingDetail(Long teachingId, Long userId) {
        return teachingDao.findParticipatedTeachingByIdAndUserId(teachingId, userId);
    }

    @Override
    public List<SavedPostDTO> getSavedPosts(Long userId) {
        return healthCommunityDao.findSavedPostsByUserId(userId);
    }

    @Override
    public List<Contact> getContactsByUser(String name, String email) {
        return contactDao.findContactsByNameAndEmail(name, email);
    }

    @Override
    public Contact getContactById(Long id) {
        return contactDao.findContactById(id);
    }

    @Override
    public List<DietPostDTO> getLikedDietPosts(Long userId) {
        return dietDao.findLikedPostsByUserId(userId);
    }

    @Override
    public DietPostDTO getDietPostById(Long postId) {
        return dietDao.findPostById(postId);
    }

    @Override
    public List<DietCommentDTO> getDietComments(Long postId) {
        return dietDao.findCommentsByPostId(postId);
    }

    @Override
    public boolean hasUserLikedPost(Long postId, Long userId) {
        return dietDao.hasUserLiked(postId, userId);
    }

    @Override
    public void likePost(Long postId, Long userId) {
        dietDao.addLike(postId, userId);
    }

    @Override
    public void unlikePost(Long postId, Long userId) {
        dietDao.removeLike(postId, userId);
    }

    @Override
    public void addComment(Long postId, Long userId, String content) {
        dietDao.saveComment(postId, userId, content);
    }
}
