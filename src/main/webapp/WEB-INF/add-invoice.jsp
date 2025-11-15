<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Add Invoice</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f0f2f5; margin: 0; padding: 0; }
        .container { max-width: 1000px; margin: 30px auto; background-color: #fff; padding: 25px 40px; border-radius: 10px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); }
        h2, h3 { color: #333; margin-bottom: 20px; }
        label { display: block; margin: 10px 0 5px 0; font-weight: bold; }
        input[type="text"], input[type="number"], input[type="email"] { width: 100%; padding: 8px 12px; margin-bottom: 15px; border-radius: 5px; border: 1px solid #ccc; box-sizing: border-box; }
        table { width: 100%; border-collapse: collapse; margin-top: 15px; border-radius: 5px; overflow: hidden; }
        th, td { padding: 12px 15px; text-align: center; }
        th { background-color: #4CAF50; color: white; }
        tr:nth-child(even) { background-color: #f9f9f9; }
        tr:hover { background-color: #e8f5e9; }
        button, input[type="submit"] { padding: 10px 18px; border: none; border-radius: 5px; cursor: pointer; font-weight: bold; }
        .add-btn { background-color: #2196F3; color: #fff; margin-top: 10px; }
        .add-btn:hover { background-color: #1976D2; }
        .remove-btn { background-color: #f44336; color: #fff; }
        .remove-btn:hover { background-color: #d32f2f; }
        input[type="submit"] { background-color: #4CAF50; color: white; margin-top: 20px; width: 100%; font-size: 16px; }
        input[type="submit"]:hover { background-color: #45a049; }
        .back-btn { display: inline-block; margin-top: 20px; text-decoration: none; color: white; background-color: #757575; padding: 10px 18px; border-radius: 5px; }
        .back-btn:hover { background-color: #424242; }
    </style>

    <script>
        function addItemRow() {
            const table = document.getElementById("itemsTable");
            const row = table.insertRow();
            row.innerHTML = `
                <td><input type="text" name="items[].name" required></td>
                <td><input type="number" name="items[].quantity" required></td>
                <td><input type="number" step="0.01" name="items[].rate" required></td>
                <td><input type="number" step="0.01" name="items[].tax" required></td>
                <td><button type="button" class="remove-btn" onclick="removeRow(this)">Remove</button></td>
            `;
            reindexItems();
        }

        function removeRow(btn) {
            const row = btn.parentNode.parentNode;
            row.parentNode.removeChild(row);
            reindexItems();
        }

        function reindexItems() {
            const rows = document.querySelectorAll("#itemsTable tr:not(:first-child)");
            rows.forEach((row, index) => {
                row.querySelectorAll("input").forEach(input => {
                    const field = input.name.split('.')[1]; // name, quantity, rate, tax
                    input.name = `items[${index}].${field}`;
                });
            });
        }
    </script>
</head>
<body>

<div class="container">
    <h2>Add New Invoice</h2>

    <form action="save" method="post">
        <h3>Company Details</h3>
        <label>Company Name:</label><input type="text" name="companyName" required>
        <label>Address:</label><input type="text" name="companyAddress">
        <label>Phone:</label><input type="text" name="companyPhone">
        <label>Email:</label><input type="email" name="companyEmail">

        <h3>Customer Details</h3>
        <label>Customer Name:</label><input type="text" name="customerName" required>
        <label>Address:</label><input type="text" name="customerAddress">
        <label>Phone:</label><input type="text" name="customerPhone">
        <label>Email:</label><input type="email" name="customerEmail">

        <h3>Items</h3>
        <table id="itemsTable">
            <tr>
                <th>Description</th>
                <th>Quantity</th>
                <th>Rate (₹)</th>
                <th>Tax (%)</th>
                <th>Action</th>
            </tr>
            <tr>
                <td><input type="text" name="items[0].name" required></td>
                <td><input type="number" name="items[0].quantity" required></td>
                <td><input type="number" step="0.01" name="items[0].rate" required></td>
                <td><input type="number" step="0.01" name="items[0].tax" required></td>
                <td><button type="button" class="remove-btn" onclick="removeRow(this)">Remove</button></td>
            </tr>
        </table>
        <button type="button" class="add-btn" onclick="addItemRow()">Add Item</button>

        <input type="submit" value="Save Invoice">
    </form>

    <a href="/" class="back-btn">Back to Invoice List</a>
</div>

</body>
</html>
