<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="../common/header.jsp" %>
<c:set var="pageTitle" value="게시판 목록"/>

<h1>게시판</h1>

<!-- 게시글 개수 표시 -->
<div class="info">
    <p>총 게시글: <strong>${boardList.size()}</strong>개</p>
</div>

<!-- 글쓰기 버튼 -->
<a href="/board/write" class="btn-write">글쓰기</a>

<!-- 게시글이 없을 때 -->
<c:if test="${empty boardList}">
    <div class="empty-message">
        <p>작성된 게시글이 없습니다.</p>
        <a href="/board/write" class="btn-write">첫 글 작성하기</a>
    </div>
</c:if>

<!-- 게시글이 있을 때 -->
<c:if test="${not empty boardList}">
    <table>
        <thead>
        <tr>
            <th style="width: 10%">번호</th>
            <th style="width: 50%">제목</th>
            <th style="width: 15%">작성자</th>
            <th style="width: 10%">조회수</th>
            <th style="width: 15%">작성일</th>
        </tr>
        </thead>
        <tbody>
        <!-- 게시글 목록 반복 -->
        <c:forEach items="${boardList}" var="board" varStatus="status">
            <tr>
                <!-- 번호 (역순) [최신글]-->
                <td>${boardList.size() - status.index}</td>

                <!-- 제목 -->
                <td class="title">
                    <a href="/board/detail/${board.id}">
                            ${board.title}

                        <!-- 조회수 100 이상이면 인기글 표시 -->
                        <c:if test="${board.viewCount >= 100}">
                            <span class="badge badge-hot">🔥 HOT</span>
                        </c:if>


                    </a>
                </td>

                <!-- 작성자 -->
                <td>
                    <c:choose>
                        <c:when test="${empty board.author}">
                            <span style="color: #999;">익명</span>
                        </c:when>
                        <c:otherwise>
                            ${board.author}
                        </c:otherwise>
                    </c:choose>
                </td>

                <!-- 조회수 -->
                <td>${board.viewCount}</td>

                <!-- 작성일 -->
                <td>
                    ${board.createdDate.toString().substring(0, 16).replace('T', ' ')}
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</c:if>

<%@ include file="../common/footer.jsp" %>