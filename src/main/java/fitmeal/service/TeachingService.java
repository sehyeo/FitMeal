package fitmeal.service;

import java.util.List;

import fitmeal.domain.TeachingPost;
import fitmeal.dto.TeachingFormDTO;

public interface TeachingService {

    // 전체 1:1 티칭 목록 조회
    public List<TeachingPost> getAllTeachingPosts();

    // 티칭 상세 정보 조회 (조회수 증가 포함)
    public TeachingPost getTeachingDetailWithViewCount(Long id);

    // 단순 상세 조회 (조회수 증가 없이)
    public TeachingPost getTeachingById(Long id);

    // 참여 여부 확인
    public boolean hasUserJoined(Long teachingId, Long userId);

    // 참여 요청 등록
    public void joinTeaching(Long teachingId, Long userId, String title);

    // 티칭 홍보글 저장
    public void saveTeaching(TeachingFormDTO form);
}