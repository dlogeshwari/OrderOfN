package com.example.retail.engine.strategy;

import com.example.retail.model.PricingRule;
import java.math.BigDecimal;

public interface PricingStrategy {
    boolean matches(PricingRule rule, BigDecimal currentPrice, int quantity);
    BigDecimal apply(PricingRule rule, BigDecimal currentPrice, int quantity);
}
