package fitmeal.service;

import java.util.List;

import fitmeal.domain.Contact;
import fitmeal.domain.TeachingPost;
import fitmeal.domain.User;
import fitmeal.dto.DietCommentDTO;
import fitmeal.dto.DietPostDTO;
import fitmeal.dto.ParticipatedTeachingDTO;
import fitmeal.dto.SavedPostDTO;

public interface MyPageService {

    // 사용자 정보 조회
    public User getUserByEmail(String email);

    // 사용자 정보 수정
    public void updateUser(User user);

    // 참여한 1:1 티칭 목록
    public List<ParticipatedTeachingDTO> getJoinedTeachings(Long userId);

    // 특정 티칭 상세
    public TeachingPost getJoinedTeachingDetail(Long teachingId, Long userId);

    // 저장한 운동 커뮤니티 게시글
    public List<SavedPostDTO> getSavedPosts(Long userId);

    // 제출한 문의 내역
    public List<Contact> getContactsByUser(String name, String email);

    // 특정 문의 상세
    public Contact getContactById(Long id);

    // 좋아요한 식단 목록
    public List<DietPostDTO> getLikedDietPosts(Long userId);

    // 식단 게시글 상세
    public DietPostDTO getDietPostById(Long postId);

    public List<DietCommentDTO> getDietComments(Long postId);

    // 좋아요 확인 및 처리
    public boolean hasUserLikedPost(Long postId, Long userId);

    public void likePost(Long postId, Long userId);

    public void unlikePost(Long postId, Long userId);

    // 댓글 추가
    public void addComment(Long postId, Long userId, String content);
}
