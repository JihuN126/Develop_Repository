<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Mypage Home</title>

<meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover">

<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

<style>
/* 0) 기본 리셋 */
html, body{ margin: 0; padding: 0; max-width: 100%; overflow-x: hidden; }
body{ background: #f4f6f8; -webkit-text-size-adjust: 100%; }

/* 1) wrap */
.wrap{
  width: 70%; margin: 0 auto; background: transparent !important;
  height: auto !important; min-height: calc(100vh - 120px);
  padding-top: 24px; padding-bottom: 24px; box-sizing: border-box;
}

/* 2) section 카드 */
.section{
  background: #ffffff; margin-bottom: 40px; padding: 30px;
  border: 1px solid #e5e7eb; border-radius: 12px;
  box-shadow: 0 4px 12px rgba(0,0,0,0.06); overflow: hidden;
}
.section-title{ font-size: 17px; font-weight: 700; margin-bottom: 20px; color: #111827; }

/* content1 */
.content1-body{ display: flex; gap: 40px; padding: 30px; align-items: stretch; }
.profile-area{ width: 280px; text-align: center; }
.profile-img{
  width: 160px; height: 160px; margin: 0 auto 24px;
  border-radius: 50%; overflow: hidden; border: 3px solid #e5e7eb; background-color: #fafafa;
}
.profile-img img{ width: 100%; height: 100%; object-fit: cover; }
.profile-area button{
  width: 100%; margin-bottom: 10px; padding: 10px 0; border-radius: 6px;
  border: 1px solid #d1d5db; background-color: #f9fafb; color: #111827; font-size: 14px; cursor: pointer;
}
.profile-info{ margin-left: auto; width: 600px; padding: 28px 32px; border: 1px solid #e5e7eb; border-radius: 10px; background-color: #ffffff; flex: 1; }
.profile-info p{ display: flex; align-items: center; gap: 16px; margin-bottom: 14px; font-size: 15px; color: #111827; }
.profile-info p span{ width: 80px; font-weight: 600; color: #6b7280; }

/* 공통 버튼 */
.custom-btn{ height: 40px; min-width: 100px; padding: 0 20px; border: none; border-radius: 8px; font-weight: 600; cursor: pointer; font-size: 14px; display: inline-flex; align-items: center; justify-content: center; }
.btn-primary-custom{ background-color: #343a40 !important; color: white !important; }
.btn-danger-outline{ background-color: #fff !important; border: 1px solid #dc3545 !important; color: #dc3545 !important; }

/* 가로 스크롤 공통 */
.horizontal-scroll{ display: flex; gap: 20px; overflow-x: auto; padding-bottom: 10px; flex-wrap: nowrap; }
.item_content{ flex: 0 0 auto; width: 180px; background: #fff; border-radius: 12px; padding: 14px; box-shadow: 0 4px 10px rgba(0,0,0,0.06); cursor: pointer; }
.poster_item{ width: 100%; height: 260px; overflow: hidden; }
.poster_item img{ width: 100%; height: 100%; object-fit: cover; }
.poster_fallback{ width:100%; height:100%; display:flex; align-items:center; justify-content:center; font-size:12px; background: #eee; }

/* 감상평 카드 */
.review-card{ width: 190px; height: 190px; flex: 0 0 auto; border-radius: 14px; border: 1px solid rgba(0,0,0,0.08); background: #fff; padding: 12px; display: flex; flex-direction: column; justify-content: space-between; cursor: pointer; }
.review-title{ font-size: 13px; font-weight: 900; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; }
.review-meta{ display: flex; justify-content: space-between; font-size: 11px; margin-top: 10px; }
.pill{ padding: 3px 8px; border-radius: 999px; background: #f0f0f0; }

/* 반응형 */
@media (max-width: 768px){ .wrap{ width: 100%; padding: 15px; } .content1-body{ flex-direction: column; } .profile-area, .profile-info{ width: 100%; margin-left: 0; } }
</style>
</head>

<body>
<%@ include file="/WEB-INF/views/common/header.jsp" %>

<div class="wrap">
    <section class="section content1">
        <div class="section-title">회원 정보</div>
        <div class="content1-body">
            <div class="profile-area">
                <div class="profile-img">
                    <img src="${not empty loginUser.picture ? loginUser.picture : pageContext.request.contextPath.concat('/resources/img/default_profile.png')}">
                </div>
                <a href="${pageContext.request.contextPath}/updateForm.me"><button>회원 정보 수정</button></a>
                <button type="button" data-toggle="modal" data-target="#pwdCheckModal">회원 탈퇴</button>
            </div>

            <div class="profile-info">
                <p><span>닉네임</span> ${loginUser.nickName}</p>
                <p><span>생년월일</span> 
                    <c:choose>
                        <c:when test="${fn:contains(loginUser.birthday, '-')}">
                            ${fn:substring(loginUser.birthday, 0, 4)}년 ${fn:substring(loginUser.birthday, 5, 7)}월 ${fn:substring(loginUser.birthday, 8, 10)}일
                        </c:when>
                        <c:otherwise>${loginUser.birthday}</c:otherwise>
                    </c:choose>
                </p>
                <p><span>나이</span> 만 ${loginUser.age}세</p>
                <p><span>성별</span> ${loginUser.gender == 'M' ? '남성' : '여성'}</p>
                <p><span>선호장르</span> ${loginUser.genreNames}</p>
                <p><span>가입일</span> 
                    ${fn:substring(loginUser.createDate, 0, 4)}년 ${fn:substring(loginUser.createDate, 5, 7)}월 ${fn:substring(loginUser.createDate, 8, 10)}일
                </p>
            </div>
        </div>
    </section>

    <section class="section content2">
        <div class="section-title">위시리스트 (좋아요/싫어요 한 영화)</div>
        <div class="horizontal-scroll">
            <c:choose>
                <c:when test="${empty wishList}">
                    <div class="empty-area">위시리스트에 담긴 영화가 없습니다.</div>
                </c:when>
                <c:otherwise>
                    <c:forEach var="m" items="${wishList}">
                        <div class="item_content" data-movie-id="${m.movieId}" data-tmdb-id="${m.movieId}">
                            <div class="poster_item js-poster" data-movie-id="${m.movieId}">
                                <div class="poster_fallback">LOADING...</div>
                            </div>
                            <div class="title_item">
                                <div class="title_txt"><c:out value="${m.movieTitle}" /></div>
                            </div>
                        </div>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </div>
    </section>

    <section class="section content3">
        <div class="section-title">내가 쓴 감상평</div>
        <div class="horizontal-scroll">
            <c:choose>
                <c:when test="${empty myReviewList}">
                    <div class="empty-area">작성한 감상평이 없습니다.</div>
                </c:when>
                <c:otherwise>
                    <c:forEach var="r" items="${myReviewList}">
                        <div class="review-card" onclick="location.href='${pageContext.request.contextPath}/detail.review?rno=${r.reviewId}'">
                            <div>
                                <div class="review-title"><c:out value="${r.reviewTitle}" /></div>
                                <div class="review-movie">🎬 <c:out value="${r.movieTitle}" /></div>
                            </div>
                            <div>
                                <div class="review-meta">
                                    <div class="pill">👀 ${r.viewCount}</div>
                                    <div class="pill">👍 ${r.likeCount}</div>
                                </div>
                                <div class="review-date" style="font-size:11px; color:#888; margin-top:5px;">
                                    📅 ${fn:substring(r.createDate, 5, 7)}월 ${fn:substring(r.createDate, 8, 10)}일, ${fn:substring(r.createDate, 2, 4)}
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </div>
    </section>

    <section class="section content4">
        <div class="section-title">내가 쓴 댓글</div>
        <div class="horizontal-scroll">
            <c:choose>
                <c:when test="${empty myCommentList}">
                    <div class="empty-area">작성한 댓글이 없습니다.</div>
                </c:when>
                <c:otherwise>
                    <c:forEach var="cmt" items="${myCommentList}">
                        <div class="item_content" data-review-id="${cmt.reviewId}" style="width:220px;">
                            <div style="display:flex; justify-content:space-between; align-items:center;">
                                <span style="font-size:11px; color:#888;">${fn:substring(cmt.createDate, 0, 10)}</span>
                                <button type="button" class="btn-del-comment" data-comment-id="${cmt.commentId}" style="font-size:11px; border:none; background:none; color:red;">삭제</button>
                            </div>
                            <div class="comment-preview" style="margin:10px 0; font-size:13px; font-weight:bold;"><c:out value="${cmt.content}" /></div>
                            <a class="comment-review-link" href="${pageContext.request.contextPath}/detail.review?rno=${cmt.reviewId}" style="font-size:12px; color:#666;">
                                [원문: <c:out value="${cmt.reviewTitle}" />]
                            </a>
                        </div>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </div>
    </section>
</div>

<jsp:include page="/WEB-INF/views/common/movieModal.jsp" />
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>

<div class="modal fade" id="pwdCheckModal">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content" style="border-radius:15px;">
            <div class="modal-header"><h5>본인 확인</h5></div>
            <div class="modal-body">
                <p>탈퇴를 위해 비밀번호를 입력해주세요.</p>
                <input type="password" id="deleteUserPwd" class="form-control" placeholder="비밀번호 입력">
                <div id="pwdErrorMsg" style="color:red; font-size:12px; display:none; margin-top:5px;">비밀번호가 틀렸습니다.</div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-dark" onclick="validatePwd()">확인</button>
                <button type="button" class="btn btn-light" data-dismiss="modal">취소</button>
            </div>
        </div>
    </div>
</div>

<div class="modal fade" id="finalConfirmModal">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-body text-center">
                <h4 style="color:red;">정말 탈퇴하시겠습니까?</h4>
                <p>탈퇴 시 모든 정보가 삭제되며 복구할 수 없습니다.</p>
                <form action="delete.me" method="post">
                    <input type="hidden" name="userId" value="${loginUser.userId}">
                    <button type="submit" class="btn btn-danger">탈퇴하기</button>
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">취소</button>
                </form>
            </div>
        </div>
    </div>
</div>

<script>
$(function(){
    loadWishListPostersAsync();
    
    // 댓글 삭제 버튼 클릭 이벤트
    $(document).on("click", ".btn-del-comment", function(e){
        e.stopPropagation();
        if(confirm("댓글을 삭제하시겠습니까?")){
            const cid = $(this).data("comment-id");
            $.post("${pageContext.request.contextPath}/mypage/comment/delete", {commentId: cid}, function(res){
                if(res === "OK") location.reload();
                else alert("삭제 실패");
            });
        }
    });
});

// 비밀번호 검증
function validatePwd() {
    const pwd = $("#deleteUserPwd").val();
    $.post("checkPwd.me", {userPwd: pwd}, function(result){
        if(result === "true"){
            $("#pwdCheckModal").modal("hide");
            $("#finalConfirmModal").modal("show");
        } else {
            $("#pwdErrorMsg").show();
        }
    });
}

// 위시리스트 포스터 로딩
function loadWishListPostersAsync() {
    let ids = [];
    $(".content2 .item_content").each(function(){
        ids.push(String($(this).data("movie-id")));
    });
    if(ids.length === 0) return;

    $.ajax({
        url: "${pageContext.request.contextPath}/mypage/wishlist/posters",
        type: "POST",
        contentType: "application/json",
        data: JSON.stringify({ movieIds: ids }),
        success: function(res){
            if(res.result === "OK"){
                Object.keys(res.posters).forEach(id => {
                    const url = res.posters[id];
                    const $posterArea = $(".poster_item[data-movie-id='"+id+"']");
                    if(url) $posterArea.html('<img src="'+url+'">');
                    else $posterArea.html('<div class="poster_fallback">NO IMAGE</div>');
                });
            }
        }
    });
}

// 위시리스트 영화 클릭 시 모달 오픈
$(document).on("click", ".content2 .item_content", function(){
    const tmdbId = $(this).data("tmdb-id");
    if(typeof openModal === 'function') openModal(tmdbId);
});
</script>
</body>
</html>