package com.mandarin.backend.kbo.service;

import com.mandarin.backend.kbo.entity.KboPlayer;
import com.mandarin.backend.kbo.entity.KboPlayerStatus;
import com.mandarin.backend.kbo.repository.KboPlayerRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class KboPlayerServiceImpl implements KboPlayerService {

    private final KboPlayerRepository kboPlayerRepository;

    @Override
    @Transactional(readOnly = true)
    public List<KboPlayer> getActivePlayersByTeam(String team) {
        return kboPlayerRepository.findByTeamAndStatusOrderByPositionAscNameAsc(team, KboPlayerStatus.ACTIVE);
    }
}
