package com.mandarin.backend.ticket.service;

import com.mandarin.backend.ticket.repository.StadiumAliasRepository;
import jakarta.annotation.PostConstruct;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class StadiumAliasDictionary {
    private final StadiumAliasRepository repo;
    private volatile List<Entry> entries = List.of();

    public record Entry(String alias, String name) {}

    @PostConstruct
    public void load() { reload(); }

    public void reload() {
        var list = repo.findAllAliasPairs().stream()
                .map(p -> new Entry(p.getAlias(), p.getName())) // alias=normalized_alias
                .sorted((a, b) -> Integer.compare(b.alias().length(), a.alias().length()))
                .toList();
        entries = List.copyOf(list);
    }

    public List<Entry> snapshot() { return entries; }
}
