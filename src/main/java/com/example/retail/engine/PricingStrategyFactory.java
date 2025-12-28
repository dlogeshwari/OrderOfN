package com.example.retail.engine;

import com.example.retail.engine.strategy.PricingStrategy;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import java.util.Map;

@Component
public class PricingStrategyFactory {

    @Autowired
    private Map<String, PricingStrategy> strategies;

    public PricingStrategy getStrategy(String ruleType) {
        return strategies.get(ruleType);
    }
}
