package com.example.retail.service;

import com.example.retail.dto.PriceDto;
import com.example.retail.engine.PricingStrategyFactory;
import com.example.retail.engine.strategy.PricingStrategy;
import com.example.retail.model.PricingRule;
import com.example.retail.model.Product;
import com.example.retail.repository.PricingRuleRepository;
import com.example.retail.repository.ProductRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

@Service
public class PriceEngineService {

    @Autowired
    private ProductRepository productRepository;

    @Autowired
    private PricingRuleRepository ruleRepository;

    @Autowired
    private PricingStrategyFactory strategyFactory;

    public PriceDto.Response computePrice(Long productId, Integer quantity) {
        Product product = productRepository.findById(productId)
                .orElseThrow(() -> new RuntimeException("Product not found"));

        BigDecimal currentPrice = product.getBasePrice();
        List<String> rulesApplied = new ArrayList<>();

        // 1. Fetch active rules sorted by priority (Chain of Responsibility via ordered list)
        List<PricingRule> rules = ruleRepository.findByIsActiveTrueOrderByPriorityDesc();

        for (PricingRule rule : rules) {
            PricingStrategy strategy = strategyFactory.getStrategy(rule.getRuleType());
            if (strategy != null && strategy.matches(rule, currentPrice, quantity)) {
                BigDecimal newPrice = strategy.apply(rule, currentPrice, quantity);
                
                // Ensure price doesn't go negative
                if (newPrice.compareTo(BigDecimal.ZERO) < 0) {
                    newPrice = BigDecimal.ZERO;
                }
                
                if (newPrice.compareTo(currentPrice) != 0) {
                     rulesApplied.add(rule.getName() + " (" + rule.getRuleType() + ")");
                     currentPrice = newPrice;
                }
            }
        }

        return new PriceDto.Response(
                product.getId(),
                product.getName(),
                product.getBasePrice(),
                currentPrice,
                rulesApplied
        );
    }
}
