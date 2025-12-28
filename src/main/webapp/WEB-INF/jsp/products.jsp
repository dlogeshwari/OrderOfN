<%@ include file="common/header.jsp" %>

    <div class="row">
        <div class="col-md-12">
            <h2 class="mb-4">Product Management</h2>

            <div class="card">
                <div class="card-header bg-primary text-white">
                    Add / Edit Product
                </div>
                <div class="card-body">
                    <form id="productForm">
                        <input type="hidden" id="productId">
                        <div class="row">
                            <div class="col-md-4 mb-3">
                                <label>Name</label>
                                <input type="text" class="form-control" id="name" required>
                            </div>
                            <div class="col-md-2 mb-3">
                                <label>Base Price</label>
                                <input type="number" step="0.01" class="form-control" id="basePrice" required>
                            </div>
                            <div class="col-md-3 mb-3">
                                <label>Category</label>
                                <input type="text" class="form-control" id="category">
                            </div>
                            <div class="col-md-3 mb-3">
                                <label>Brand</label>
                                <input type="text" class="form-control" id="brand">
                            </div>
                            <div class="col-md-2 mb-3">
                                <label>Stock</label>
                                <input type="number" class="form-control" id="stockQuantity" value="0">
                            </div>
                        </div>
                        <button type="submit" class="btn btn-success">Save Product</button>
                        <button type="button" class="btn btn-secondary" onclick="resetForm()">Clear</button>
                    </form>
                </div>
            </div>

            <div class="card">
                <div class="card-header">
                    Product List
                </div>
                <div class="card-body">
                    <table class="table table-striped" id="productTable">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Name</th>
                                <th>Price</th>
                                <th>Category</th>
                                <th>Brand</th>
                                <th>Stock</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <!-- Populated by JS -->
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <script>
        const API_URL = '/api/products';

        $(document).ready(function () {
            loadProducts();

            $('#productForm').submit(function (e) {
                e.preventDefault();
                saveProduct();
            });
        });

        function loadProducts() {
            $.get(API_URL, function (data) {
                let rows = '';
                data.forEach(p => {
                    rows += `
                    <tr>
                        <td>\${p.id}</td>
                        <td>\${p.name}</td>
                        <td>$\${p.basePrice}</td>
                        <td>\${p.category || '-'}</td>
                        <td>\${p.brand || '-'}</td>
                        <td>\${p.stockQuantity}</td>
                        <td>
                            <button class="btn btn-sm btn-info" onclick='editProduct(\${JSON.stringify(p)})'>Edit</button>
                            <button class="btn btn-sm btn-danger" onclick="deleteProduct(\${p.id})">Delete</button>
                        </td>
                    </tr>
                `;
                });
                $('#productTable tbody').html(rows);
            });
        }

        function saveProduct() {
            const id = $('#productId').val();
            const product = {
                name: $('#name').val(),
                basePrice: $('#basePrice').val(),
                category: $('#category').val(),
                brand: $('#brand').val(),
                stockQuantity: $('#stockQuantity').val()
            };

            const method = id ? 'PUT' : 'POST';
            const url = id ? `\${API_URL}/\${id}` : API_URL;

            $.ajax({
                url: url,
                type: method,
                contentType: 'application/json',
                data: JSON.stringify(product),
                success: function () {
                    loadProducts();
                    resetForm();
                }
            });
        }

        function editProduct(product) {
            $('#productId').val(product.id);
            $('#name').val(product.name);
            $('#basePrice').val(product.basePrice);
            $('#category').val(product.category);
            $('#brand').val(product.brand);
            $('#stockQuantity').val(product.stockQuantity);
            window.scrollTo(0, 0);
        }

        function deleteProduct(id) {
            if (confirm('Are you sure?')) {
                $.ajax({
                    url: `\${API_URL}/\${id}`,
                    type: 'DELETE',
                    success: function () {
                        loadProducts();
                    }
                });
            }
        }

        function resetForm() {
            $('#productId').val('');
            $('#productForm')[0].reset();
        }
    </script>

    </body>

    </html>