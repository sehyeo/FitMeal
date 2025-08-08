package fitmeal.service;

import java.util.List;

import fitmeal.domain.Diet;
import fitmeal.dto.DietCommentDTO;
import fitmeal.dto.DietPostDTO;

public interface DietService {

    // 식단 등록
    public void saveDiet(Diet diet);

    // 유저 ID로 식단 조회
    public List<Diet> getDietsByUserId(Long userId);

    // 식단 ID로 조회
    public Diet getDietById(Long id);

    // 식단 수정
    public void updateDiet(Diet diet);

    // 식단 삭제
    public void deleteDiet(Long id);

    // 식단 공유 게시글 전체 조회
    public List<DietPostDTO> getAllPosts();

    // 공유 게시글 등록
    public void saveDietPost(Long userId, String title, String content, String mealDate, String imageUrl);

    // 공유 게시글 상세 조회
    public DietPostDTO getPostById(Long id);

    // 댓글 조회
    public List<DietCommentDTO> getCommentsByPostId(Long postId);

    // 댓글 저장
    public void saveComment(Long postId, Long userId, String content);

    // 좋아요 여부 확인
    public boolean hasUserLiked(Long postId, Long userId);

    // 좋아요 추가
    public void addLike(Long postId, Long userId);

    // 좋아요 취소
    public void removeLike(Long postId, Long userId);
}