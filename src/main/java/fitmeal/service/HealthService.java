package fitmeal.service;

import java.util.List;

import fitmeal.domain.HealthPost;
import fitmeal.domain.HealthReport;

public interface HealthService {

    // 커뮤니티 게시글 전체 조회 or 검색
    public List<HealthPost> getPosts(String category, String keyword);

    // 게시글 작성
    public void createPost(Long userId, String writer, String category, String title, String content);

    // 게시글 상세 조회
    public HealthPost getPostById(Long id);

    // 조회수 증가
    public void increaseViewCount(Long id);

    // 게시글 저장
    public void savePost(Long userId, Long postId, String title);

    // 게시글 신고
    public void reportPost(Long userId, Long postId, String title, String reason);

    // 게시글 수정
    public void updatePost(HealthPost post, String title, String content);

    // 게시글 삭제
    public void deletePost(Long id);

    // 운동 보고서 조회
    public HealthReport getHealthReport(Long userId, String date);

    // 운동 보고서 저장 또는 수정
    public void saveHealthReport(HealthReport report);
}