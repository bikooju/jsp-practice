<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="../common/header.jsp" %>

<script>
    function confirmDelete() {
        if(confirm('정말 삭제하시겠습니까?')) {
            location.href = '/board/delete/${board.id}';
        }
    }
</script>

<div style="border-bottom: 2px solid #e9ecef; padding-bottom: 20px; margin-bottom: 20px;">
    <h1 style="font-size: 28px; margin-bottom: 15px;">${board.title}</h1>
    <div style="display: flex; gap: 20px; color: #666; font-size: 14px;">
        <span>작성자: ${board.author}</span>
        <span>조회수: ${board.viewCount}</span>
        <span>작성일: ${board.createdDate.toString().substring(0, 16).replace('T', ' ')}</span>
    </div>
</div>

<div style="min-height: 300px; padding: 30px 0; line-height: 1.8; color: #333; font-size: 16px; white-space: pre-wrap;">
    ${board.content}
</div>

<div class="buttons">
    <a href="/board/list" class="btn btn-secondary">목록</a>
    <a href="/board/edit/${board.id}" class="btn btn-primary">수정</a>
    <button onclick="confirmDelete()" class="btn btn-danger">삭제</button>
</div>

<%@ include file="../common/footer.jsp" %>
