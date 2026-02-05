package com.mandarin.backend.ticket.service;

import com.mandarin.backend.ticket.repository.TeamAliasRepository;
import jakarta.annotation.PostConstruct;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

//매칭 정확도 위해 긴 alias 먼저 매칭되도록 길이 내림차순 정렬
@Service
@RequiredArgsConstructor
public class TeamAliasDictionary {
    private final TeamAliasRepository repo;
    private volatile List<Entry> entries = List.of();

    public record Entry(String alias, String code) {}

    @PostConstruct
    public void load() { reload(); }

    public void reload() {
        var list = repo.findAllAliasPairs().stream()
                .map(p -> new Entry(p.getAlias(), p.getCode())) // alias=normalized_alias
                .sorted((a,b) -> Integer.compare(b.alias().length(), a.alias().length()))
                .toList();
        entries = List.copyOf(list);
    }

    public List<Entry> snapshot() { return entries; }
}

