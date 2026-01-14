<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="../common/header.jsp" %>

<script>
    function validateForm() {
        var title = document.getElementById('title').value.trim();
        var author = document.getElementById('author').value.trim();
        var content = document.getElementById('content').value.trim();
        
        if(title === '') {
            alert('제목을 입력해주세요.');
            document.getElementById('title').focus();
            return false;
        }
        
        if(author === '') {
            alert('작성자를 입력해주세요.');
            document.getElementById('author').focus();
            return false;
        }
        
        if(content === '') {
            alert('내용을 입력해주세요.');
            document.getElementById('content').focus();
            return false;
        }
        
        return true;
    }
</script>

<h1>게시글 작성</h1>

<form action="/board/write" method="post" onsubmit="return validateForm()">
    <div class="form-group">
        <label for="title">
            제목 <span class="required">*</span>
        </label>
        <input 
            type="text" 
            id="title" 
            name="title" 
            placeholder="제목을 입력하세요"
            maxlength="200">
        <p class="help-text">최대 200자까지 입력 가능합니다.</p>
    </div>
    
    <div class="form-group">
        <label for="author">
            작성자 <span class="required">*</span>
        </label>
        <input 
            type="text" 
            id="author" 
            name="author" 
            placeholder="작성자명을 입력하세요"
            maxlength="50">
        <p class="help-text">최대 50자까지 입력 가능합니다.</p>
    </div>
    
    <div class="form-group">
        <label for="content">
            내용 <span class="required">*</span>
        </label>
        <textarea 
            id="content" 
            name="content" 
            placeholder="내용을 입력하세요"></textarea>
        <p class="help-text">내용을 자유롭게 작성해주세요.</p>
    </div>
    
    <div class="buttons">
        <button type="submit" class="btn btn-success">작성</button>
        <a href="/board/list" class="btn btn-secondary">취소</a>
    </div>
</form>

<%@ include file="../common/footer.jsp" %>
