package fitmeal.service.impl;

import java.util.Date;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import fitmeal.dao.HealthCommunityDao;
import fitmeal.dao.HealthReportDao;
import fitmeal.domain.HealthPost;
import fitmeal.domain.HealthReport;
import fitmeal.service.HealthService;

@Service
public class HealthServiceImpl implements HealthService {
	
	@Autowired
    private HealthCommunityDao healthCommunityDao;

    @Autowired
    private HealthReportDao healthReportDao;

    @Override
    public List<HealthPost> getPosts(String category, String keyword) {
        if ((category == null || category.isEmpty()) && (keyword == null || keyword.isEmpty())) {
            return healthCommunityDao.findAll();
        } else {
            return healthCommunityDao.search(category, keyword);
        }
    }

    @Override
    public void createPost(Long userId, String writer, String category, String title, String content) {
        HealthPost post = new HealthPost();
        post.setUserId(userId);
        post.setWriter(writer);
        post.setCategory(category);
        post.setTitle(title);
        post.setContent(content);
        post.setCreatedDate(new Date());
        post.setViewCount(0);
        healthCommunityDao.insert(post);
    }

    @Override
    public HealthPost getPostById(Long id) {
        return healthCommunityDao.findById(id);
    }

    @Override
    public void increaseViewCount(Long id) {
        healthCommunityDao.increaseViewCount(id);
    }

    @Override
    public void savePost(Long userId, Long postId, String title) {
        healthCommunityDao.savePost(userId, postId, title);
    }

    @Override
    public void reportPost(Long userId, Long postId, String title, String reason) {
        healthCommunityDao.reportPost(userId, postId, title, reason);
    }

    @Override
    public void updatePost(HealthPost post, String title, String content) {
        post.setTitle(title);
        post.setContent(content);
        healthCommunityDao.update(post);
    }

    @Override
    public void deletePost(Long id) {
        healthCommunityDao.delete(id);
    }

    @Override
    public HealthReport getHealthReport(Long userId, String date) {
        return healthReportDao.findByUserIdAndDate(userId, date);
    }

    @Override
    public void saveHealthReport(HealthReport report) {
        HealthReport existing = healthReportDao.findByUserIdAndDate(report.getUserId(), report.getDate());
        if (existing != null) {
            healthReportDao.update(report);
        } else {
            healthReportDao.insert(report);
        }
    }
}
