<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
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

        .rating-section {
            margin-top: 10px;
            font-size: 20px;
            display: flex;
            align-items: center;
        }

        .stars {
            display: inline-flex;
            position: relative;
            color: #ddd;
        }

        .stars-filled {
            position: absolute;
            top: 0;
            left: 0;
            color: #ff9800;
            overflow: hidden;
            white-space: nowrap;
        }

        .rating-value {
            color: #333;
            margin-left: 8px;
            font-weight: bold;
        }

        .price-section {
            margin-top: 10px;
            font-size: 16px;
        }

        .discount-badge {
            color: green;
            font-weight: bold;
        }

        .mrp {
            text-decoration: line-through;
            color: #666;
        }

        .price {
            font-weight: bold;
            color: #333;
        }

        .button-group {
            display: flex;
            gap: 10px;
            margin-top: 15px;
        }

        .btn {
            flex: 1;
            padding: 10px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
            font-weight: bold;
        }

        .btn-buy {
            background-color: #333;
            color: white;
        }

        .btn-buy:hover {
            background-color: #000;
        }

        .btn-cart {
            background-color: #555;
            color: white;
        }

        .btn-cart:hover {
            background-color: #222;
        }

        @media (max-width: 1024px) {
            .grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 768px) {
            body {
                padding: 10px;
            }

            .header {
                flex-direction: column;
                gap: 8px;
                text-align: center;
            }

            .grid {
                grid-template-columns: 1fr;
                gap: 15px;
            }

            .card h3 {
                font-size: 16px;
            }

            .rating-section {
                font-size: 16px;
            }

            .price-section {
                font-size: 14px;
            }

            .button-group {
                flex-direction: column;
            }

            .btn {
                width: 100%;
            }
        }

        @media (max-width: 480px) {
            .card {
                padding: 12px;
            }

            .card h3 {
                font-size: 14px;
            }

            .rating-section {
                font-size: 14px;
            }

            .price-section {
                font-size: 12px;
            }

            .btn {
                padding: 8px;
                font-size: 12px;
            }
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
            <div class="rating-section">
                <div class="stars">
                    ★★★★★
                    <div class="stars-filled" style="width: ${book.rating * 20}%">
                        ★★★★★
                    </div>
                </div>
                <span class="rating-value">${book.rating}</span>
            </div>
            <div class="price-section">
                <span class="discount-badge">↓ ${book.discount}%</span>
                <span class="mrp">₹${book.mrp}</span>
                <span class="price">₹${book.price}</span>
            </div>
            <div class="button-group">
                <button class="btn btn-cart">Add to Cart</button>
                <button class="btn btn-buy">Buy</button>
            </div>
        </div>
    </c:forEach>

</div>

</body>
</html>
