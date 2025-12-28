<%@ include file="common/header.jsp" %>

    <div class="row">
        <div class="col-md-8 offset-md-2">
            <h2 class="mb-4 text-center">Price Testing Engine</h2>

            <div class="card">
                <div class="card-body">
                    <form id="priceForm">
                        <div class="mb-3">
                            <label>Select Product</label>
                            <select class="form-control" id="productSelect" required>
                                <option value="">Loading products...</option>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label>Quantity</label>
                            <input type="number" class="form-control" id="quantity" value="1" min="1" required>
                        </div>
                        <button type="submit" class="btn btn-primary w-100">Compute Price</button>
                    </form>
                </div>
            </div>

            <div id="resultSection" style="display:none;" class="result-box">
                <h4>Calculation Result</h4>
                <hr>
                <div class="row">
                    <div class="col-md-6">
                        <p><strong>Product:</strong> <span id="resName"></span></p>
                        <p><strong>Base Price:</strong> $<span id="resBase"></span></p>
                    </div>
                    <div class="col-md-6 text-end">
                        <h3 class="text-success">Final Price: $<span id="resFinal"></span></h3>
                    </div>
                </div>

                <div class="mt-3">
                    <h6>Rules Applied:</h6>
                    <ul id="resRules" class="list-group">
                        <!-- Rules here -->
                    </ul>
                </div>
            </div>
        </div>
    </div>

    <script>
        $(document).ready(function () {
            // Load products for dropdown
            $.get('/api/products', function (data) {
                let options = '<option value="">-- Select Product --</option>';
                data.forEach(p => {
                    options += `<option value="\${p.id}">\${p.name} ($ \${p.basePrice})</option>`;
                });
                $('#productSelect').html(options);
            });

            $('#priceForm').submit(function (e) {
                e.preventDefault();
                computePrice();
            });
        });

        function computePrice() {
            const req = {
                productId: $('#productSelect').val(),
                quantity: $('#quantity').val()
            };

            if (!req.productId) { alert("Select a product"); return; }

            $.ajax({
                url: '/api/price/compute',
                type: 'POST',
                contentType: 'application/json',
                data: JSON.stringify(req),
                success: function (res) {
                    $('#resultSection').show();
                    $('#resName').text(res.productName);
                    $('#resBase').text(res.basePrice);
                    $('#resFinal').text(res.finalPrice);

                    let rulesHtml = '';
                    if (res.appliedRules && res.appliedRules.length > 0) {
                        res.appliedRules.forEach(r => {
                            rulesHtml += `<li class="list-group-item list-group-item-info">\${r}</li>`;
                        });
                    } else {
                        rulesHtml = '<li class="list-group-item">No rules applied</li>';
                    }
                    $('#resRules').html(rulesHtml);
                },
                error: function () {
                    alert("Error computing price");
                }
            });
        }
    </script>

    </body>

    </html>