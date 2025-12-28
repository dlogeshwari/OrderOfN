package com.example.retail.controller;

import com.example.retail.dto.PriceDto;
import com.example.retail.service.PriceEngineService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/price")
public class PriceComputeController {

    @Autowired
    private PriceEngineService priceEngineService;

    @PostMapping("/compute")
    public PriceDto.Response computePrice(@RequestBody PriceDto.Request request) {
        return priceEngineService.computePrice(request.getProductId(), request.getQuantity());
    }
}
