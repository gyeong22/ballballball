package com.mandarin.backend.kbo.service;

import com.mandarin.backend.kbo.entity.KboPlayer;

import java.util.List;

public interface KboPlayerService {

    List<KboPlayer> getActivePlayersByTeam(String team);
}
