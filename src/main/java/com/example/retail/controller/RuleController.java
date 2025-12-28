package com.example.retail.controller;

import com.example.retail.model.PricingRule;
import com.example.retail.service.PricingRuleService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/rules")
public class RuleController {

    @Autowired
    private PricingRuleService service;

    @GetMapping
    public List<PricingRule> getAllRules() {
        return service.findAll();
    }

    @GetMapping("/{id}")
    public ResponseEntity<PricingRule> getRule(@PathVariable Long id) {
        return service.findById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public PricingRule createRule(@RequestBody PricingRule rule) {
        return service.save(rule);
    }

    @PutMapping("/{id}")
    public ResponseEntity<PricingRule> updateRule(@PathVariable Long id, @RequestBody PricingRule rule) {
        return service.findById(id)
                .map(existing -> {
                    rule.setId(id);
                    return ResponseEntity.ok(service.save(rule));
                })
                .orElse(ResponseEntity.notFound().build());
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteRule(@PathVariable Long id) {
        service.deleteById(id);
        return ResponseEntity.ok().build();
    }
}
