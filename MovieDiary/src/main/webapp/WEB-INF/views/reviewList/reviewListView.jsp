<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>게시판</title>

<meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover">

<style>
body {
      font-family: 'Noto Sans KR', sans-serif;
      background-color:#f4f6f9;
      color: #333;
      margin: 0;
      padding: 0;
      max-width: 100%;
      overflow-x: hidden;
      -webkit-text-size-adjust: 100%;
      }
      
.board-wrap {
    width: 70%;
    height: 100vh;
    margin: 0 auto;
    padding: 50px;
    border: 1px solid var;
    background: rgba(255,255,255,0.05);
    border-radius: 18px;
	box-shadow: 0 18px 60px rgba(0,0,0,0.1);
    box-sizing: border-box;
}
        
.board-top {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 15px;
    gap: 10px;
    flex-wrap: wrap; /* ✅ 모바일 줄바꿈 */
}

.custom-select {
        padding: 8px 12px;
        border: 1px solid #ddd;
        border-radius: 5px;
        font-size: 14px;
        color: #555;
        outline: none;
        cursor: pointer;
        transition: all 0.2s;
        max-width: 100%;
    }
.custom-select:hover, .custom-select:focus {
        border-color: #333;
    }
    
.board-top-left,
.board-top-right {
    display: flex;
    gap: 8px;
    flex-wrap: wrap; /* ✅ 모바일 줄바꿈 */
}

.board-top-right a{
    display: inline-flex;
    align-items: center;
    justify-content: center;
    padding: 10px 14px;
    border-radius: 10px;
    border: 1px solid rgba(0,0,0,0.08);
    background: #fff;
    color: #111;
    font-weight: 700;
    text-decoration: none;
    transition: transform .12s ease, box-shadow .12s ease, border-color .12s ease;
}
.board-top-right a:hover{
    transform: translateY(-1px);
    border-color: rgba(125,211,252,0.35);
}

.board-table {
    width: 100%;
    border-collapse: collapse;
}

.board-table th {
    background-color: #f8f9fa;
    color: #555;
    font-weight: 600;
    text-align: center;
}

.board-table td {
    border-bottom: 1px solid #ddd;
    padding: 12px 8px;
    text-align: center;
}

.paging {
    margin-top: 20px;
    text-align: center;
    align-items: center;
}

.comment-area {
    margin-top: 40px;
}

.board-table tbody tr {
    cursor: pointer;
}

.board-table tbody tr:hover {
    background-color: #f5f5f5;
}

.paging{
	display: flex;
	justify-content: center;
    flex-wrap: wrap;
}

.search-area {
    display: flex;
    justify-content: center;
    align-items: center;
    margin-top: 40px;
    gap: 8px;
    width: 100%;
    flex-wrap: wrap; /* ✅ 모바일 줄바꿈 */
}

.search-area .custom-select {
    width: 100px;
    height: 45px;
    padding: 0 10px;
    border: 1px solid #ddd;
    border-radius: 5px;
    font-size: 14px;
    color: #555;
    outline: none;
    cursor: pointer;
}

.search-area input[type="text"] {
    width: 300px;
    height: 45px;
    padding: 0 15px;
    border: 1px solid #ddd;
    border-radius: 5px;
    outline: none;
    font-size: 14px;
    box-sizing: border-box;
    transition: border-color 0.2s;
    max-width: 100%;
}
.search-area input[type="text"]:focus {
    border-color: #333;
}

.btn-search {
    height: 45px;
    padding: 0 25px;
    background-color: #333;
    color: white;
    border: none;
    border-radius: 5px;
    font-size: 15px;
    font-weight: 600;
    cursor: pointer;
    transition: background 0.2s;
}
.btn-search:hover {
    background-color: #111;
}
    
#sortOption,
#searchOption{
	cursor: pointer; 
}

/* ✅ 테이블 긴 텍스트(제목/작성자) 넘침 방지 */
.board-table td:nth-child(2),
.board-table td:nth-child(3){
    word-break: break-word;
}

/* =========================
   ✅ 모바일 대응(추가)
   ========================= */
@media (max-width: 992px){
    .board-wrap{
        width: 92%;
        padding: 28px;
        height: auto;         /* ✅ 모바일에서 100vh 고정 해제 */
        min-height: calc(100vh - 120px);
    }
}

@media (max-width: 768px){
    .board-wrap{
        width: 100%;
        padding: 18px 12px;
        border-radius: 14px;
    }

    h3{
        font-size: 18px;
        margin-bottom: 10px;
    }

    .board-top-left select{
        width: 100%;
        min-width: 160px;
    }

    /* ✅ 테이블 스크롤로 안전하게 */
    .board-table{
        min-width: 720px; /* 컬럼 6개 유지 */
    }
    .board-table-wrapper{
        width: 100%;
        overflow-x: auto;
        -webkit-overflow-scrolling: touch;
        border-radius: 12px;
    }

    /* ✅ 페이지네이션 줄바꿈 */
    .pagination{
        flex-wrap: wrap;
        justify-content: center;
        gap: 6px;
    }

    /* ✅ 검색 영역: 2줄로 자연스럽게 */
    .search-area .custom-select{
        width: 110px;
        height: 42px;
    }
    .search-area input[type="text"]{
        width: 100%;
        max-width: 520px;
        height: 42px;
    }
    .btn-search{
        width: 100%;
        max-width: 180px;
        height: 42px;
    }
}

@media (max-width: 390px){
    .search-area .custom-select{ width: 96px; }
    .btn-search{ max-width: 160px; }
}
</style>
</head>


<body>

<jsp:include page="/WEB-INF/views/common/header.jsp" />

<div class="board-wrap">

    <h3>감상평 게시판</h3>

    <div class="board-top">
	    <form id="listSort" action="${empty map ? 'reviewList.bo' : 'searchList.bo' }" method="get">
			
			<c:if test="${not empty map}">
				<input type="hidden" name="condition" value="${map.condition}">
				<input type="hidden" name="keyword" value="${map.keyword}">
			</c:if>
			
           <div class="board-top-left">
                <select name="sort" onchange="changeSort()" class="custom-select">
                    <option value="date" ${sort eq 'date' ? 'selected' : ''}>작성일순</option>
                    <option value="count" ${sort eq 'count' ? 'selected' : ''}>조회수순</option>
                    <option value="like" ${sort eq 'like' ? 'selected' : '' }>좋아요순</option>
                </select>
            </div>
            
	    </form>

        <div class="board-top-right">
			<a href="${pageContext.request.contextPath}/insert.review">감상평 작성</a>            
        </div>
    </div>
    
    <script>
    	function changeSort(){
    		document.getElementById("listSort").submit();
    	}
    </script>

    <table class="board-table">
        <thead>
            <tr>
                <th>글번호</th>
                <th>제목</th>
                <th>작성자</th>
                <th>조회수</th>
                <th>좋아요</th>
                <th>작성일</th>
            </tr>
        </thead>

        <tbody>
            <c:choose>
					<c:when test="${empty list }">
						<tr>
							<td colspan='6'>조회된 게시글이 없습니다.</td>
						</tr>
					</c:when>
					<c:otherwise>
						<c:forEach items="${list}" var="b">
							<tr>
								<td>${b.reviewId}</td>
			                    <td>${b.reviewTitle}</td>
			                    <td>${b.nickname}</td>
			                    <td>${b.viewCount}</td>
			                    <td>${b.likeCount}</td>
			                    <td>${b.createDate}</td>
							</tr>
						</c:forEach>
					</c:otherwise>
				</c:choose>
        </tbody>
    </table>
    
    <!-- 상세 페이지 이동 -->
    <c:if test="${not empty list }">
    	<script>
    		$(function(){
    			
    			$(".board-table tbody tr").click(function(){
    				let rno = $(this).children().first().text()
    				location.href = "detail.review?rno="+rno;
    			})
    			
    		});
    	</script>
    </c:if>
    
    <c:url var="url" value="${empty map ? 'reviewList.bo' : 'searchList.bo' }">
    
    	<c:if test="${not empty map}">
			<c:param name="condition" value="${map.condition}"/>    
			<c:param name="keyword" value="${map.keyword}"/>    
    	</c:if>
    	
    	<c:param name="sort" value="${sort}"/>
    	<c:param name="page"></c:param>
    </c:url>
    
    
   <div class="paging">
        <ul class="pagination">
        
	        <c:choose>
		        <c:when test="${pi.currentPage eq 1}">
	    	    	<li class="page-item disabled" ><a class="page-link" href="#">이전</a></li>
	        	</c:when>
	        	<c:otherwise>
	        		<li class="page-item"><a class="page-link" href="${url}${pi.currentPage-1}">이전</a></li>
	        	</c:otherwise>
	        </c:choose>
        
        	<c:forEach begin="${pi.startPage}" end="${pi.endPage}" var="i">
        		<li class="page-item ${i eq pi.currentPage ? 'disabled':''}"><a class="page-link" href="${url}${i}">${i}</a></li>
        	</c:forEach>
        	
        	<c:choose>
        		<c:when test="${pi.currentPage eq pi.maxPage}">
        			<li class="page-item disabled"><a class="page-link" href="#">다음</a></li>
        		</c:when>
				<c:otherwise>
					<li class="page-item"><a class="page-link" href="${url}${pi.currentPage+1}">다음</a></li>
				</c:otherwise>
        	</c:choose>
        </ul>
    </div>
		
	<form action="${contextRoot}/searchList.bo" method="get" class="search-area">
			<select name="condition" class="custom-select">
				<option value="title">제목</option>
				<option value="writer">작성자</option>
			</select>
		
	        <input type="text" name="keyword" value="${map.keyword}" placeholder="검색어 입력">
			<button type="submit" class="btn-search">검색</button>
	</form>	
</div>

	<jsp:include page="/WEB-INF/views/common/footer.jsp"/>

</body>
</html>