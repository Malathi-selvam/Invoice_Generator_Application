<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>View Invoice</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f0f2f5; margin:0; padding:0;}
        .container { max-width: 900px; margin: 30px auto; background-color: #fff; padding: 25px 40px; border-radius: 10px; box-shadow: 0 4px 15px rgba(0,0,0,0.1);}
        h2, h3 { color: #333; margin-bottom: 20px; }
        table { width: 100%; border-collapse: collapse; margin-top: 15px; }
        th, td { padding: 12px 15px; text-align: center; border-bottom: 1px solid #ddd; }
        th { background-color: #4CAF50; color: white; }
        tr:hover { background-color: #e8f5e9; }
        .info-table td { text-align: left; padding: 5px; }
        .totals-table { width: 50%; float: right; margin-top: 20px; }
        .totals-table td { text-align: right; padding: 5px; }
        a.button { padding: 8px 16px; border-radius: 5px; text-decoration: none; color: white; font-weight: bold; margin: 5px; }
        .back-btn { background-color: #757575; }
        .back-btn:hover { background-color: #424242; }
        .pdf-btn { background-color: #FF9800; }
        .pdf-btn:hover { background-color: #F57C00; }
    </style>
</head>
<body>
<div class="container">
    <h2>Invoice Details</h2>

    <div style="overflow:auto;">
        <table class="info-table" style="width:100%; margin-bottom:20px;">
            <tr>
                <td>
                    <h3>Company Info</h3>
                    <p><strong>Name:</strong> ${invoice.companyName}</p>
                    <p><strong>Address:</strong> ${invoice.companyAddress}</p>
                    <p><strong>Phone:</strong> ${invoice.companyPhone}</p>
                    <p><strong>Email:</strong> ${invoice.companyEmail}</p>
                </td>
                <td>
                    <h3>Customer Info</h3>
                    <p><strong>Name:</strong> ${invoice.customerName}</p>
                    <p><strong>Address:</strong> ${invoice.customerAddress}</p>
                    <p><strong>Phone:</strong> ${invoice.customerPhone}</p>
                    <p><strong>Email:</strong> ${invoice.customerEmail}</p>
                </td>
            </tr>
        </table>

        <h3>Items</h3>
        <table>
            <tr>
                <th>Description</th>
                <th>Quantity</th>
                <th>Rate (₹)</th>
                <th>Tax (%)</th>
                <th>Total (₹)</th>
            </tr>
            <c:forEach var="item" items="${invoice.items}">
                <tr>
                    <td>${item.name}</td>
                    <td>${item.quantity}</td>
                    <td>${item.rate}</td>
                    <td>${item.tax}</td>
                    <td>
                        <c:set var="itemTotal" value="${item.quantity * item.rate + (item.quantity * item.rate * item.tax / 100)}"/>
                        ${itemTotal}
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty invoice.items}">
                <tr>
                    <td colspan="5">No items added.</td>
                </tr>
            </c:if>
        </table>

        <table class="totals-table">
            <tr><td>Subtotal:</td><td>₹ ${invoice.subtotal}</td></tr>
            <tr><td>Total Tax:</td><td>₹ ${invoice.totalTax}</td></tr>
            <tr><td><strong>Grand Total:</strong></td><td><strong>₹ ${invoice.grandTotal}</strong></td></tr>
        </table>
    </div>

    <div style="clear:both; margin-top:30px;">
        <a href="${pageContext.request.contextPath}/invoices/" class="button back-btn">Back to Invoice List</a>
        <a href="${pageContext.request.contextPath}/invoices/download/${invoice.id}" class="button pdf-btn">Download PDF</a>
    </div>
</div>
</body>
</html>
