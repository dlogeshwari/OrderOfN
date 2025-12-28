# Smart Retail Price Engine & Admin Console

A simplified rule-based dynamic pricing system with a backend API (Spring Boot) and an admin UI (JSP/Servlet).

## Features
- **Product Management**: CRUD operations for products.
- **Dynamic Pricing Rules**: Create rules for Percentage Discount, Flat Discount, and Bulk Pricing.
- **Pricing Engine**:
    - **Strategy Pattern**: Different algorithms for different rule types.
    - **Chain of Responsibility**: Applies high-priority rules first.
    - **Factory Pattern**: Instantiates strategies dynamically.
- **Admin Console**: Clean UI for managing products/rules and testing prices.

## Architecture
- **Backend**: Spring Boot 3.x
- **Frontend**: JSP + Bootstrap 5 + jQuery
- **Database**: H2 In-Memory (configured), MySQL (compatible scripts provided in `src/main/resources/schema.sql`)

### Design Patterns Used
1.  **Strategy Pattern** (`PricingStrategy`): Used to encapsulate different discount calculation logic (`PercentageDiscountStrategy`, `FlatDiscountStrategy`, `BulkPricingStrategy`) allowing the engine to be open for extension but closed for modification.
2.  **Factory Pattern** (`PricingStrategyFactory`): Used to decouple the creation of strategy objects from the engine logic.
3.  **Chain of Responsibility** (Lite): The `PriceEngineService` processes a chain of active rules ordered by priority, passing the price through each applicable rule.

## How to Run
### Prerequisites
- Java 17+
- Maven 3.x

### Steps
1.  **Run the batch script**:
    ```bash
    run.bat
    ```
    OR
2.  **Manual Start**:
    ```bash
    mvn spring-boot:run
    ```

3.  **Access the Console**:
    Open Browser: [http://localhost:8080](http://localhost:8080)

## API Endpoints
- `GET /api/products` - List products
- `POST /api/products` - Add product
- `GET /api/rules` - List rules
- `POST /api/price/compute` - Calculate price `{productId: 1, quantity: 5}`

## Assumptions
- H2 Database is used for ease of setup/grading.
- Security is not implemented (public access).
- "Bulk Pricing" logic is implemented as a flat discount off the total price if condition is met (simplified for demo).
