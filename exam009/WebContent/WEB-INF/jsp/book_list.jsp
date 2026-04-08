<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>图书信息列表</title>
    <style>
        table {
            border-collapse: collapse;
            width: 90%;
            margin: 0 auto;
        }
        th, td {
            border: 1px solid #333;
            padding: 8px;
            text-align: center;
            font-size: 14px;
        }
        th {
            background-color: #f0f0f0;
            font-weight: bold;
        }
        a {
            text-decoration: none;
            color: #0066cc;
            margin: 0 5px;
        }
        a:hover {
            color: #ff0000;
        }
        .add-btn {
            display: block;
            width: 120px;
            height: 30px;
            line-height: 30px;
            background-color: #0099ff;
            color: white;
            text-align: center;
            margin: 20px auto;
            border-radius: 5px;
        }
        .header {
            text-align: center;
            margin: 20px 0;
        }
        .price {
            color: #ff6600;
            font-weight: bold;
        }
        .stock-low {
            color: #ff0000;
            font-weight: bold;
        }
        .stock-normal {
            color: #009900;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>图书信息列表</h1>
    </div>
    <!-- 新增图书按钮 -->
    <a href="${pageContext.request.contextPath}/book/toAdd" class="add-btn">新增图书</a>
    <!-- 图书列表表格 -->
    <table>
        <tr>
            <th>ID</th>
            <th>图书编号</th>
            <th>图书名称</th>
            <th>作者</th>
            <th>ISBN</th>
            <th>价格</th>
            <th>库存</th>
            <th>分类</th>
            <th>操作</th>
        </tr>
        <!-- 遍历图书列表 -->
        <c:forEach items="${bookList}" var="book">
            <tr>
                <td>${book.id}</td>
                <td>${book.bookNo}</td>
                <td>${book.bookName}</td>
                <td>${book.author}</td>
                <td>${book.isbn}</td>
                <td class="price">￥${book.price}</td>
                <td class="${book.stock <= 10 ? 'stock-low' : 'stock-normal'}">${book.stock}</td>
                <td>${book.category}</td>
                <td>
                    <a href="${pageContext.request.contextPath}/book/toUpdate?id=${book.id}">修改</a>
                    <a href="${pageContext.request.contextPath}/book/delete?id=${book.id}" onclick="return confirm('确定要删除该图书吗？')">删除</a>
                </td>
            </tr>
        </c:forEach>
    </table>
</body>
</html>