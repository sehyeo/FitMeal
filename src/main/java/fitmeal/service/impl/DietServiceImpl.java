package fitmeal.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import fitmeal.dao.DietDao;
import fitmeal.domain.Diet;
import fitmeal.dto.DietCommentDTO;
import fitmeal.dto.DietPostDTO;
import fitmeal.service.DietService;

@Service
public class DietServiceImpl implements DietService {
	
	@Autowired
    private DietDao dietDao;

    @Override
    public void saveDiet(Diet diet) {
        dietDao.insertDiet(diet);
    }

    @Override
    public List<Diet> getDietsByUserId(Long userId) {
        return dietDao.findByUserId(userId);
    }

    @Override
    public Diet getDietById(Long id) {
        return dietDao.findById(id);
    }

    @Override
    public void updateDiet(Diet diet) {
        dietDao.updateDiet(diet);
    }

    @Override
    public void deleteDiet(Long id) {
        dietDao.deleteById(id);
    }

    @Override
    public List<DietPostDTO> getAllPosts() {
        return dietDao.findAllPosts();
    }

    @Override
    public void saveDietPost(Long userId, String title, String content, String mealDate, String imageUrl) {
        dietDao.saveDietPost(userId, title, content, mealDate, imageUrl);
    }

    @Override
    public DietPostDTO getPostById(Long id) {
        return dietDao.findPostById(id);
    }

    @Override
    public List<DietCommentDTO> getCommentsByPostId(Long postId) {
        return dietDao.findCommentsByPostId(postId);
    }

    // 댓글 저장
    public void saveComment(Long postId, Long userId, String content) {
        dietDao.saveComment(postId, userId, content);
    }

    // 좋아요 여부 확인
    public boolean hasUserLiked(Long postId, Long userId) {
        return dietDao.hasUserLiked(postId, userId);
    }

    // 좋아요 추가
    public void addLike(Long postId, Long userId) {
        dietDao.addLike(postId, userId);
    }

    // 좋아요 취소
    public void removeLike(Long postId, Long userId) {
        dietDao.removeLike(postId, userId);
    }
}
