package com.mandarin.backend.companion.controller;


import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1/companions")
public class CompanionController {

    @PostMapping("/{companionId}")
    public ResponseEntity<?> createCompanion(@PathVariable Long companionId){
        return ResponseEntity.ok(null);
    }

    @PatchMapping("/{companionId}")
    public ResponseEntity<?> updateCompanion(@PathVariable Long companionId){
        return ResponseEntity.ok(null);
    }

    @GetMapping
    public ResponseEntity<?> getCompanions(){
        return ResponseEntity.ok(null);
    }

    @DeleteMapping("/{companionId}")
    public ResponseEntity<?> deleteCompanion(@PathVariable Long companionId){
        return ResponseEntity.ok(null);
    }



}
