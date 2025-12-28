package com.example.retail.service;

import com.example.retail.dto.PriceDto;
import com.example.retail.engine.PricingStrategyFactory;
import com.example.retail.engine.strategy.PricingStrategy;
import com.example.retail.model.PricingRule;
import com.example.retail.model.Product;
import com.example.retail.repository.PricingRuleRepository;
import com.example.retail.repository.ProductRepository;
import org.junit.jupiter.api.Assertions;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.Mockito;
import org.mockito.junit.jupiter.MockitoExtension;

import java.math.BigDecimal;
import java.util.Arrays;
import java.util.Optional;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
public class PriceEngineTest {

    @Mock
    private ProductRepository productRepository;

    @Mock
    private PricingRuleRepository ruleRepository;

    @Mock
    private PricingStrategyFactory strategyFactory;

    @Mock
    private PricingStrategy mockStrategy;

    @InjectMocks
    private PriceEngineService priceEngineService;

    @Test
    public void testComputePrice_ApplyPercentageDiscount() {
        // Given
        Product product = new Product();
        product.setId(1L);
        product.setName("Test Product");
        product.setBasePrice(new BigDecimal("100.00"));

        PricingRule rule = new PricingRule();
        rule.setName("10% Off");
        rule.setRuleType("PERCENTAGE_DISCOUNT");
        rule.setValue(new BigDecimal("10.00"));

        when(productRepository.findById(1L)).thenReturn(Optional.of(product));
        when(ruleRepository.findByIsActiveTrueOrderByPriorityDesc()).thenReturn(Arrays.asList(rule));
        when(strategyFactory.getStrategy("PERCENTAGE_DISCOUNT")).thenReturn(mockStrategy);
        when(mockStrategy.matches(any(), any(), eq(1))).thenReturn(true);
        when(mockStrategy.apply(any(), any(), eq(1))).thenReturn(new BigDecimal("90.00"));

        // When
        PriceDto.Response response = priceEngineService.computePrice(1L, 1);

        // Then
        Assertions.assertEquals(new BigDecimal("90.00"), response.getFinalPrice());
        Assertions.assertEquals(1, response.getAppliedRules().size());
        Assertions.assertTrue(response.getAppliedRules().get(0).contains("10% Off"));
    }
}
