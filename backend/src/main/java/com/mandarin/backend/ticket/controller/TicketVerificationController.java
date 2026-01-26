package com.mandarin.backend.ticket.controller;

import com.mandarin.backend.ticket.entity.TicketVerification;
import com.mandarin.backend.ticket.repository.TicketVerificationRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.Map;
import java.util.UUID;

@RestController
@RequestMapping("/api/v1/tickets/verifications")
@RequiredArgsConstructor
public class TicketVerificationController {

    private final TicketVerificationRepository repo;

    @PostMapping
    public Map<String, Object> create(@RequestParam("userId") Long userId,
                                      @RequestParam("imageUrl") String imageUrl) {
        TicketVerification v = TicketVerification.create(userId, imageUrl);
        repo.save(v);
        return Map.of(
                "verificationId", v.getVerificationId(),
                "status", v.getStatus().name()
        );
    }

    @GetMapping("/{id}")
    public TicketVerification get(@PathVariable("id") UUID id) {
        return repo.findById(id).orElseThrow();
    }
}

