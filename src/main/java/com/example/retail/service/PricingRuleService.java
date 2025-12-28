package com.example.retail.service;

import com.example.retail.model.PricingRule;
import com.example.retail.repository.PricingRuleRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class PricingRuleService {

    @Autowired
    private PricingRuleRepository repository;

    public List<PricingRule> findAll() {
        return repository.findAll();
    }

    public Optional<PricingRule> findById(Long id) {
        return repository.findById(id);
    }

    public PricingRule save(PricingRule rule) {
        return repository.save(rule);
    }

    public void deleteById(Long id) {
        repository.deleteById(id);
    }
}
