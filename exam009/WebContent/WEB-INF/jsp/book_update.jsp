<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>修改图书</title>
    <style>
        .form-container {
            width: 500px;
            margin: 50px auto;
            padding: 20px;
            border: 1px solid #ccc;
            border-radius: 10px;
            background-color: #f9f9f9;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-group label {
            display: inline-block;
            width: 100px;
            font-weight: bold;
        }
        .form-group input, .form-group select, .form-group textarea {
            width: 250px;
            padding: 5px;
            border: 1px solid #ccc;
            border-radius: 3px;
        }
        .form-group textarea {
            height: 80px;
            resize: vertical;
        }
        .button-group {
            text-align: center;
            margin-top: 20px;
        }
        .btn {
            padding: 8px 20px;
            margin: 0 10px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
        }
        .btn-primary {
            background-color: #0099ff;
            color: white;
        }
        .btn-secondary {
            background-color: #6c757d;
            color: white;
        }
        .header {
            text-align: center;
            margin-bottom: 30px;
        }
    </style>
</head>
<body>
    <div class="form-container">
        <div class="header">
            <h2>修改图书</h2>
        </div>
        <form action="${pageContext.request.contextPath}/book/update" method="post">
            <input type="hidden" name="id" value="${book.id}">
            <div class="form-group">
                <label for="bookNo">图书编号：</label>
                <input type="text" id="bookNo" name="bookNo" value="${book.bookNo}" required>
            </div>
            <div class="form-group">
                <label for="bookName">图书名称：</label>
                <input type="text" id="bookName" name="bookName" value="${book.bookName}" required>
            </div>
            <div class="form-group">
                <label for="author">作者：</label>
                <input type="text" id="author" name="author" value="${book.author}" required>
            </div>
            <div class="form-group">
                <label for="isbn">ISBN：</label>
                <input type="text" id="isbn" name="isbn" value="${book.isbn}" required>
            </div>
            <div class="form-group">
                <label for="price">价格：</label>
                <input type="number" id="price" name="price" step="0.01" min="0" value="${book.price}" required>
            </div>
            <div class="form-group">
                <label for="stock">库存：</label>
                <input type="number" id="stock" name="stock" min="0" value="${book.stock}" required>
            </div>
            <div class="form-group">
                <label for="category">分类：</label>
                <select id="category" name="category" required>
                    <option value="">请选择分类</option>
                    <option value="文学" ${book.category == '文学' ? 'selected' : ''}>文学</option>
                    <option value="小说" ${book.category == '小说' ? 'selected' : ''}>小说</option>
                    <option value="历史" ${book.category == '历史' ? 'selected' : ''}>历史</option>
                    <option value="科学" ${book.category == '科学' ? 'selected' : ''}>科学</option>
                    <option value="技术" ${book.category == '技术' ? 'selected' : ''}>技术</option>
                    <option value="艺术" ${book.category == '艺术' ? 'selected' : ''}>艺术</option>
                    <option value="哲学" ${book.category == '哲学' ? 'selected' : ''}>哲学</option>
                    <option value="其他" ${book.category == '其他' ? 'selected' : ''}>其他</option>
                </select>
            </div>
            <div class="form-group">
                <label for="description">描述：</label>
                <textarea id="description" name="description">${book.description}</textarea>
            </div>
            <div class="button-group">
                <button type="submit" class="btn btn-primary">保存修改</button>
                <a href="${pageContext.request.contextPath}/book/list" class="btn btn-secondary">取消</a>
            </div>
        </form>
    </div>
</body>
</html>