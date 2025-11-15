<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Invoice List</title>
    <style>
        /* General body and container styling */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f0f2f5;
            margin: 0;
            padding: 0;
        }
        .container {
            max-width: 1200px;
            margin: 40px auto;
            background-color: #fff;
            padding: 25px 40px;
            border-radius: 10px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
        }

        h2 {
            color: #333;
            margin-bottom: 25px;
        }

        /* Table styling */
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th, td {
            padding: 12px 15px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }

        th {
            background-color: #4CAF50;
            color: white;
            text-transform: uppercase;
        }

        tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        tr:hover {
            background-color: #e8f5e9;
        }

        /* Buttons styling */
        a.button {
            text-decoration: none;
            padding: 8px 14px;
            border-radius: 5px;
            font-weight: bold;
            color: #fff;
            margin: 0 5px;
            transition: background-color 0.3s;
        }

        a.add-btn {
            background-color: #2196F3;
        }
        a.add-btn:hover {
            background-color: #1976D2;
        }

        a.view-btn {
            background-color: #4CAF50;
        }
        a.view-btn:hover {
            background-color: #388E3C;
        }

        a.pdf-btn {
            background-color: #FF9800;
        }
        a.pdf-btn:hover {
            background-color: #F57C00;
        }

        a.delete-btn {
            background-color: #f44336;
        }
        a.delete-btn:hover {
            background-color: #d32f2f;
        }

        /* Responsive table for small screens */
        @media (max-width: 768px) {
            table, thead, tbody, th, td, tr {
                display: block;
            }
            th, td {
                text-align: right;
                padding-left: 50%;
                position: relative;
            }
            th::before, td::before {
                position: absolute;
                left: 15px;
                width: 45%;
                padding-right: 10px;
                white-space: nowrap;
                text-align: left;
                font-weight: bold;
            }
            th::before { content: attr(data-header); }
        }
    </style>
</head>
<body>
<div class="container">
    <h2>All Invoices</h2>
    <a href="${pageContext.request.contextPath}/invoices/add" class="button add-btn">Add New Invoice</a>
    <table>
        <tr>
            <th>ID</th>
            <th>Customer</th>
            <th>Grand Total (₹)</th>
            <th>Actions</th>
        </tr>
        <c:forEach var="invoice" items="${invoices}">
            <tr>
                <td>${invoice.id}</td>
                <td>${invoice.customerName}</td>
                <td>${invoice.grandTotal}</td>
                <td>
                    <a href="${pageContext.request.contextPath}/invoices/view/${invoice.id}" class="button view-btn">View</a>
                    <a href="${pageContext.request.contextPath}/invoices/download/${invoice.id}" class="button pdf-btn">PDF</a>
                    <a href="${pageContext.request.contextPath}/invoices/delete/${invoice.id}" class="button delete-btn">Delete</a>
                </td>
            </tr>
        </c:forEach>
    </table>
</div>
</body>
</html>
