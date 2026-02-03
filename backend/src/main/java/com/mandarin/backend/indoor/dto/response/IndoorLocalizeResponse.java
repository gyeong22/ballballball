package com.mandarin.backend.indoor.dto.response;

import com.mandarin.backend.indoor.dto.common.IndoorLocalizeBest;
import com.mandarin.backend.indoor.dto.common.IndoorLocalizeCandidate;
import com.mandarin.backend.indoor.dto.common.IndoorLocalizeReason;
import com.mandarin.backend.indoor.dto.common.IndoorLocalizeStatus;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;

import java.util.List;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class IndoorLocalizeResponse {

    private IndoorLocalizeStatus status;

    private IndoorLocalizeBest best;

    @Builder.Default
    private List<IndoorLocalizeCandidate> candidates = List.of();

    private IndoorLocalizeReason reason;
}
