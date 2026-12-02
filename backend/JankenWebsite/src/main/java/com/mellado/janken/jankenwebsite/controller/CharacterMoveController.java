package com.mellado.janken.jankenwebsite.controller;

import com.mellado.janken.jankenwebsite.entity.CharacterMove;
import com.mellado.janken.jankenwebsite.repository.CharacterMoveRepository;
import com.mellado.janken.jankenwebsite.service.NotationConverterService;
import org.springframework.web.bind.annotation.*;
import org.tinylog.Logger;

import java.util.ArrayList;
import java.util.List;

@CrossOrigin(origins = "http://localhost:3000")
@RestController
@RequestMapping("/api/character-moves")
public class CharacterMoveController {

    private final CharacterMoveRepository characterMoveRepository;
    private final NotationConverterService notationConverterService;

    public CharacterMoveController(CharacterMoveRepository characterMoveRepository, NotationConverterService notationConverterService) {
        this.characterMoveRepository = characterMoveRepository;
        this.notationConverterService = notationConverterService;
    }

    @GetMapping
    public List<CharacterMove> getAllCharacterMoves() {
        Logger.info("GET request received for all character moves");
        List<CharacterMove> moves = characterMoveRepository.findAllByOrderByCharacterMoveNameDesc();
        Logger.debug("Retrieved {} character moves from the Janken database", moves.size());
        return moves;
    }

    @GetMapping("/notation-images")
    public List<String> getComboSequence(@RequestParam String moveInputSequence) {
        Logger.info("GET request received for notation images with input sequence: {}", moveInputSequence);
        List<String> imageUrls = getStrings(moveInputSequence, notationConverterService);
        Logger.debug("Generated {} image URLs for input sequence: {}", imageUrls.size(), moveInputSequence);
        return imageUrls;
    }

    static List<String> getStrings(@RequestParam String moveInputSequence, NotationConverterService notationConverterService) {
        Logger.debug("Parsing move input sequence: {}", moveInputSequence);
        String[] characters = moveInputSequence.split(",");

        List<String> imageUrls = new ArrayList<>();
        for (String character : characters) {
            String imageUrl = notationConverterService.getImageForCharacter(character.trim());
            if (!imageUrl.isEmpty()) {
                Logger.debug("Found image URL for character '{}': {}", character, imageUrl);
                imageUrls.add(imageUrl);
            } else {
                Logger.warn("No image URL found for character '{}'", character);
            }
        }

        Logger.debug("Generated image URLs: {}", imageUrls);
        return imageUrls;
    }
}
