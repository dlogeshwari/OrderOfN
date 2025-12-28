-- Products Table
CREATE TABLE IF NOT EXISTS products (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    base_price DECIMAL(10, 2) NOT NULL,
    category VARCHAR(100),
    brand VARCHAR(100),
    stock_quantity INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Pricing Rules Table
CREATE TABLE IF NOT EXISTS pricing_rules (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    rule_type VARCHAR(50) NOT NULL, -- PERCENTAGE, FLAT, BULK
    rule_value DECIMAL(10, 2), -- The discount amount or percentage
    priority INT DEFAULT 0, -- Higher number = Higher priority
    condition_json clob, -- JSON storable condition e.g. {"min_qty": 5}
    is_active BOOLEAN DEFAULT TRUE
);

-- Seed Data (Optional, for demo)
INSERT INTO products (name, base_price, category, brand, stock_quantity) VALUES 
('Running Shoes', 120.00, 'Footwear', 'Nike', 50),
('Cotton T-Shirt', 25.00, 'Apparel', 'Gap', 100),
('Smartphone', 800.00, 'Electronics', 'Samsung', 20);

INSERT INTO pricing_rules (name, rule_type, rule_value, priority, condition_json) VALUES
('Summer Sale 10%', 'PERCENTAGE_DISCOUNT', 10.00, 1, '{}'),
('Bulk Buy > 5', 'BULK_PRICING', 15.00, 2, '{"min_qty": 5}');
