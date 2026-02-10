<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Book Store</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f5f5f5;
            margin: 0;
            padding: 20px;
        }

        .header {
            background: #222;
            color: white;
            padding: 15px;
            display: flex;
            justify-content: space-between;
        }

        .grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            margin-top: 20px;
        }

        .card {
            background: white;
            padding: 15px;
            border-radius: 8px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.15);
        }

        .card img {
            width: 100%;
            height: 200px;
            object-fit: cover;
        }

        .price {
            font-weight: bold;
            margin-top: 10px;
        }

        .discount {
            color: green;
        }
    </style>
</head>
<body>

<div class="header">
    <div>User: <b>${userId}</b></div>
    <div>Role: <b>${role}</b></div>
</div>

<div class="grid">

    <c:forEach var="book" items="${books}">
        <div class="card">
            <img src="images/${book.image}" alt="${book.name}">
            <h3>${book.name}</h3>
            <p class="price">₹ ${book.price}</p>
            <p class="discount">${book.discount}% OFF</p>
        </div>
    </c:forEach>

</div>

</body>
</html>
