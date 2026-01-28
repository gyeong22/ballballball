package com.mandarin.backend.companion.dto;


import com.mandarin.backend.companion.entity.ApplicationStatus;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;

import java.util.UUID;

@Getter
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class ApplicationCreateRequest {

    private String message;

    private String appliedSource;

    private UUID appliedRequestId;

}
