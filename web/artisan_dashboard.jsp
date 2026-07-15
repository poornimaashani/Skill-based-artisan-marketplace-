<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Artisan Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-4">
        <h2>Artisan Dashboard - Manage Your Crafts</h2>
        <hr>
        <div class="row">
            <div class="col-md-5">
                <div class="card p-3 shadow-sm">
                    <h4>Add New Product / Craft</h4>
                    <form action="ProductServlet" method="POST">
                        <div class="mb-3">
                            <label class="form-label">Product Title</label>
                            <input type="text" name="txtTitle" class="form-control" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Price (Rs.)</label>
                            <input type="number" step="0.01" name="txtPrice" class="form-control" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Description</label>
                            <textarea name="txtDescription" class="form-control" rows="3" required></textarea>
                        </div>
                        <button type="submit" class="btn btn-primary">Upload Product</button>
                    </form>
                </div>
            </div>
            
            <div class="col-md-7">
                <div class="card p-3 shadow-sm">
                    <h4>Received Orders (පාරිභෝගික ඇණවුම්)</h4>
                    <table class="table table-striped mt-2">
                        <thead>
                            <tr>
                                <th>Order ID</th>
                                <th>Product</th>
                                <th>Customer</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>#1001</td>
                                <td>Handmade Wood Carving</td>
                                <td>Amal Perera</td>
                                <td><span class="badge bg-warning">Pending</span></td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</body>
</html>