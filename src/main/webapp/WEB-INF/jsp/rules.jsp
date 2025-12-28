<%@ include file="common/header.jsp" %>

    <div class="row">
        <div class="col-md-12">
            <h2 class="mb-4">Pricing Rules Console</h2>

            <div class="card">
                <div class="card-header bg-warning text-dark">
                    Add / Edit Pricing Rule
                </div>
                <div class="card-body">
                    <form id="ruleForm">
                        <input type="hidden" id="ruleId">
                        <div class="row">
                            <div class="col-md-4 mb-3">
                                <label>Rule Name</label>
                                <input type="text" class="form-control" id="name" required>
                            </div>
                            <div class="col-md-3 mb-3">
                                <label>Type</label>
                                <select class="form-control" id="ruleType">
                                    <option value="PERCENTAGE_DISCOUNT">Percentage Discount</option>
                                    <option value="FLAT_DISCOUNT">Flat Discount</option>
                                    <option value="BULK_PRICING">Bulk Pricing</option>
                                </select>
                            </div>
                            <div class="col-md-2 mb-3">
                                <label>Value</label>
                                <input type="number" step="0.01" class="form-control" id="value" required>
                            </div>
                            <div class="col-md-2 mb-3">
                                <label>Priority</label>
                                <input type="number" class="form-control" id="priority" value="0">
                            </div>
                            <div class="col-md-1 mb-3">
                                <label>Active</label>
                                <input type="checkbox" class="form-check-input mt-2" id="isActive" checked>
                            </div>
                            <div class="col-md-12 mb-3">
                                <label>Condition JSON (e.g., {"min_qty": 5})</label>
                                <textarea class="form-control" id="conditionJson" rows="2">{}</textarea>
                            </div>
                        </div>
                        <button type="submit" class="btn btn-success">Save Rule</button>
                        <button type="button" class="btn btn-secondary" onclick="resetForm()">Clear</button>
                    </form>
                </div>
            </div>

            <div class="card">
                <div class="card-header">
                    Active Rules
                </div>
                <div class="card-body">
                    <table class="table table-striped" id="ruleTable">
                        <thead>
                            <tr>
                                <th>Priority</th>
                                <th>Name</th>
                                <th>Type</th>
                                <th>Value</th>
                                <th>Condition</th>
                                <th>Active</th>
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
        const API_URL = '/api/rules';

        $(document).ready(function () {
            loadRules();

            $('#ruleForm').submit(function (e) {
                e.preventDefault();
                saveRule();
            });
        });

        function loadRules() {
            $.get(API_URL, function (data) {
                // Sort by priority desc locally or rely on API
                data.sort((a, b) => b.priority - a.priority);

                let rows = '';
                data.forEach(r => {
                    rows += `
                    <tr>
                        <td>\${r.priority}</td>
                        <td>\${r.name}</td>
                        <td>\${r.ruleType}</td>
                        <td>\${r.value}</td>
                        <td><code>\${r.conditionJson}</code></td>
                        <td>\${r.isActive ? '<span class="badge bg-success">Yes</span>' : '<span class="badge bg-secondary">No</span>'}</td>
                        <td>
                            <button class="btn btn-sm btn-info" onclick='editRule(\${JSON.stringify(r)})'>Edit</button>
                            <button class="btn btn-sm btn-danger" onclick="deleteRule(\${r.id})">Delete</button>
                        </td>
                    </tr>
                `;
                });
                $('#ruleTable tbody').html(rows);
            });
        }

        function saveRule() {
            const id = $('#ruleId').val();
            // Basic JSON validation
            let jsonVal = $('#conditionJson').val();
            try {
                JSON.parse(jsonVal);
            } catch (e) {
                alert("Invalid JSON format in Condition");
                return;
            }

            const rule = {
                name: $('#name').val(),
                ruleType: $('#ruleType').val(),
                value: $('#value').val(),
                priority: $('#priority').val(),
                conditionJson: jsonVal,
                isActive: $('#isActive').is(':checked')
            };

            const method = id ? 'PUT' : 'POST';
            const url = id ? `\${API_URL}/\${id}` : API_URL;

            $.ajax({
                url: url,
                type: method,
                contentType: 'application/json',
                data: JSON.stringify(rule),
                success: function () {
                    loadRules();
                    resetForm();
                }
            });
        }

        function editRule(rule) {
            $('#ruleId').val(rule.id);
            $('#name').val(rule.name);
            $('#ruleType').val(rule.ruleType);
            $('#value').val(rule.value);
            $('#priority').val(rule.priority);
            $('#conditionJson').val(rule.conditionJson);
            $('#isActive').prop('checked', rule.isActive);
            window.scrollTo(0, 0);
        }

        function deleteRule(id) {
            if (confirm('Are you sure?')) {
                $.ajax({
                    url: `\${API_URL}/\${id}`,
                    type: 'DELETE',
                    success: function () {
                        loadRules();
                    }
                });
            }
        }

        function resetForm() {
            $('#ruleId').val('');
            $('#ruleForm')[0].reset();
            $('#conditionJson').val('{}');
            $('#isActive').prop('checked', true);
        }
    </script>

    </body>

    </html>