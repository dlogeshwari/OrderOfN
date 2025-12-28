package com.example.retail.model;

import jakarta.persistence.*;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;
import java.math.BigDecimal;

@Entity
@Table(name = "pricing_rules")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class PricingRule {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String name;

    @Column(name = "rule_type", nullable = false)
    private String ruleType; // PERCENTAGE_DISCOUNT, FLAT_DISCOUNT, BULK_PRICING

    @Column(name = "rule_value")
    private BigDecimal value; // Discount amount or percentage

    private Integer priority; // Higher applies first (or last depending on chain logic)

    @Column(name = "condition_json", columnDefinition = "CLOB")
    private String conditionJson; // Simplified JSON string for conditions

    @Column(name = "is_active")
    private Boolean isActive = true;
}
