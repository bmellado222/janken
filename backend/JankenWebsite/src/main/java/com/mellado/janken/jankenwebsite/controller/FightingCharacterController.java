package com.mellado.janken.jankenwebsite.controller;

import com.mellado.janken.jankenwebsite.entity.FightingCharacter;
import com.mellado.janken.jankenwebsite.repository.FightingCharacterRepository;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.tinylog.Logger;

import java.util.List;

@CrossOrigin(origins = "http://localhost:3000")
@RestController
@RequestMapping("/api/fighting-characters")
public class FightingCharacterController {
    private final FightingCharacterRepository fightingCharacterRepository;

    public FightingCharacterController(FightingCharacterRepository fightingCharacterRepository) {
        this.fightingCharacterRepository = fightingCharacterRepository;
    }

    @GetMapping
    public List<FightingCharacter> getAllFightingCharacters() {
        Logger.info("GET request received: Fetching all fighting characters.");
        List<FightingCharacter> fightingCharacters = fightingCharacterRepository.findAllByOrderByFightingCharacterName();
        Logger.debug("Fetched {} fighting characters from the database.", fightingCharacters.size());
        if (fightingCharacters.isEmpty()) {
            Logger.warn("No fighting characters found in the Janken database.");
        }
        Logger.info("Successfully retrieved fighting characters, sending response.");
        return fightingCharacters;
    }
}
