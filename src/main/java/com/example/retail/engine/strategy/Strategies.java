package com.example.retail.engine.strategy;

import com.example.retail.model.PricingRule;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.stereotype.Component;

import java.math.BigDecimal;
import java.util.Map;

@Component("PERCENTAGE_DISCOUNT")
class PercentageDiscountStrategy implements PricingStrategy {
    @Override
    public boolean matches(PricingRule rule, BigDecimal currentPrice, int quantity) {
        return "PERCENTAGE_DISCOUNT".equals(rule.getRuleType());
    }

    @Override
    public BigDecimal apply(PricingRule rule, BigDecimal currentPrice, int quantity) {
        BigDecimal discount = currentPrice.multiply(rule.getValue().divide(BigDecimal.valueOf(100)));
        return currentPrice.subtract(discount);
    }
}

@Component("FLAT_DISCOUNT")
class FlatDiscountStrategy implements PricingStrategy {
    @Override
    public boolean matches(PricingRule rule, BigDecimal currentPrice, int quantity) {
         return "FLAT_DISCOUNT".equals(rule.getRuleType());
    }

    @Override
    public BigDecimal apply(PricingRule rule, BigDecimal currentPrice, int quantity) {
        return currentPrice.subtract(rule.getValue());
    }
}

@Component("BULK_PRICING")
class BulkPricingStrategy implements PricingStrategy {
    private final ObjectMapper mapper = new ObjectMapper();

    @Override
    public boolean matches(PricingRule rule, BigDecimal currentPrice, int quantity) {
        if (!"BULK_PRICING".equals(rule.getRuleType())) return false;
        try {
            // Simple parsing for min_qty
             Map<String, Object> condition = mapper.readValue(rule.getConditionJson(), Map.class);
             if (condition.containsKey("min_qty")) {
                 int minQty = (int) condition.get("min_qty");
                 return quantity >= minQty;
             }
        } catch (Exception e) {
            // Log error or ignore
        }
        return false;
    }

    @Override
    public BigDecimal apply(PricingRule rule, BigDecimal currentPrice, int quantity) {

         return currentPrice.subtract(rule.getValue());
    }
}
