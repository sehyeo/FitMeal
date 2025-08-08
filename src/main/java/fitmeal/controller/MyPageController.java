package fitmeal.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import fitmeal.domain.Contact;
import fitmeal.domain.TeachingPost;
import fitmeal.domain.User;
import fitmeal.dto.DietCommentDTO;
import fitmeal.dto.DietPostDTO;
import fitmeal.dto.ParticipatedTeachingDTO;
import fitmeal.dto.SavedPostDTO;
import fitmeal.service.MyPageService;
import jakarta.servlet.http.HttpSession;

@Controller
public class MyPageController {

	@Autowired
    private MyPageService myPageService;
	
	// 마이페이지 조회
	@GetMapping("/mypage")
    public String mypage(HttpSession session, Model model) {
    	User loginUser = (User) session.getAttribute("loginUser");
        User user = myPageService.getUserByEmail(loginUser.getEmail());

        model.addAttribute("user", user);
        return "mypage/mypage";
    }

	// 회원정보 수정
    @GetMapping("/mypage/edit")
    public String editForm(HttpSession session, Model model) {
        User loginUser = (User) session.getAttribute("loginUser");
        User user = myPageService.getUserByEmail(loginUser.getEmail());
        model.addAttribute("user", user);
        return "mypage/mypage-edit";
    }

    // 회원정보 수정 제출
    @PostMapping("/mypage/edit")
    public String updateUser(@ModelAttribute User formUser, HttpSession session) {
        User loginUser = (User) session.getAttribute("loginUser");

        // 기존 정보 유지하며 일부만 수정
        loginUser.setName(formUser.getName());
        loginUser.setGender(formUser.getGender());
        loginUser.setAgeGroup(formUser.getAgeGroup());
        loginUser.setHeight(formUser.getHeight());
        loginUser.setWeight(formUser.getWeight());
        loginUser.setTargetWeight(formUser.getTargetWeight());

        myPageService.updateUser(loginUser);

        session.setAttribute("loginUser", loginUser);

        return "redirect:/mypage";
    }
    
    // 참여한 1:1 티칭 내역 조회
    @GetMapping("/mypage/mypage-teaching")
    public String myTeachingList(HttpSession session, Model model) {
        User loginUser = (User) session.getAttribute("loginUser");
        List<ParticipatedTeachingDTO> list = myPageService.getJoinedTeachings(loginUser.getId());
        model.addAttribute("joinedTeachings", list);
        return "mypage/mypage-teaching";
    }

    // 참여한 1:1 티칭 내역 상세 페이지 조회
    @GetMapping("/mypage/mypage-teaching-detail/{id}")
    public String teachingDetail(@PathVariable Long id, HttpSession session, Model model) {
        User loginUser = (User) session.getAttribute("loginUser");

        TeachingPost teachingPost = myPageService.getJoinedTeachingDetail(id, loginUser.getId());

        if (teachingPost == null) {
            return "redirect:/mypage/mypage-teaching";
        }

        model.addAttribute("teach", teachingPost);
        return "mypage/mypage-teaching-detail";
    }
    
    // 저장한 운동 커뮤니티 게시글 내역 조회
    @GetMapping("/mypage/mypage-saved")
    public String mySavedPosts(HttpSession session, Model model) {
        User loginUser = (User) session.getAttribute("loginUser");

        List<SavedPostDTO> savedPosts = myPageService.getSavedPosts(loginUser.getId());
        model.addAttribute("savedPosts", savedPosts);

        return "mypage/mypage-saved";
    }
    
    // 제출한 문의 내역 조회
    @GetMapping("/mypage/mypage-contact")
    public String mypageContact(HttpSession session, Model model) {
        User loginUser = (User) session.getAttribute("loginUser");

        List<Contact> contactList = myPageService.getContactsByUser(loginUser.getName(), loginUser.getEmail());
        model.addAttribute("contactList", contactList);

        return "mypage/mypage-contact";
    }

    // 제출한 문의 내역 상세페이지 조회
    @GetMapping("/mypage/mypage-contact-detail/{id}")
	public String contactDetail(@PathVariable Long id, Model model, HttpSession session) {
	    User loginUser = (User) session.getAttribute("loginUser");

        Contact contact = myPageService.getContactById(id);
	    if (contact == null || !contact.getEmail().equals(loginUser.getEmail())) {
	        return "redirect:/mypage/mypage-contact";
	    }

	    model.addAttribute("contact", contact);
	    return "mypage/mypage-contact-detail";
	}
    
    // 좋아요한 식단 목록 조회
    @GetMapping("/mypage/mypage-diet")
    public String likedDietPosts(HttpSession session, Model model) {
        User loginUser = (User) session.getAttribute("loginUser");
        User user = myPageService.getUserByEmail(loginUser.getEmail());
        List<DietPostDTO> likedPosts = myPageService.getLikedDietPosts(loginUser.getId());
        
        model.addAttribute("user", user);
        model.addAttribute("likedPosts", likedPosts);
        return "mypage/mypage-diet";
    }
    
    // 좋아요한 식단 상세 페이지 조회
    @GetMapping("/mypage/mypage-diet-detail/{id}")
    public String likedDietDetail(@PathVariable Long id, HttpSession session, Model model) {
        User loginUser = (User) session.getAttribute("loginUser");

        DietPostDTO post = myPageService.getDietPostById(id);
        List<DietCommentDTO> comments = myPageService.getDietComments(id);
        boolean liked = myPageService.hasUserLikedPost(id, loginUser.getId());

        model.addAttribute("post", post);
        model.addAttribute("comments", comments);
        model.addAttribute("likeMessage", liked ? "이미 좋아요한 게시물입니다." : null);

        return "mypage/mypage-diet-detail";
    }

    // 좋아요한 식단 상세 페이지 - 좋아요 기능
    @PostMapping("/mypage/mypage-diet-detail/{postId}/like")
    public String likeDietFromMyPage(@PathVariable Long postId, HttpSession session, RedirectAttributes redirectAttributes) {
        User loginUser = (User) session.getAttribute("loginUser");

        boolean isLiked = myPageService.hasUserLikedPost(postId, loginUser.getId());

        if (isLiked) {
            myPageService.unlikePost(postId, loginUser.getId());
            redirectAttributes.addFlashAttribute("likeMessage", "좋아요가 취소되었습니다.");
        } else {
            myPageService.likePost(postId, loginUser.getId());
            redirectAttributes.addFlashAttribute("likeMessage", "좋아요가 반영되었습니다.");
        }

        return "redirect:/mypage/mypage-diet-detail/" + postId;
    }

    // 좋아요한 식단 상세 페이지 - 댓글 기능
    @PostMapping("/mypage/mypage-diet-detail/{postId}/comment")
    public String submitComment(@PathVariable Long postId,
                                @RequestParam String content,
                                HttpSession session) {
        User loginUser = (User) session.getAttribute("loginUser");
        myPageService.addComment(postId, loginUser.getId(), content);
        return "redirect:/mypage/mypage-diet-detail/" + postId;
    }
}
