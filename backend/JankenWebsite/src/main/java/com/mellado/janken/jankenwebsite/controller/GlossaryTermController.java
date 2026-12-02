package com.mellado.janken.jankenwebsite.controller;

import com.mellado.janken.jankenwebsite.entity.GlossaryTerms;
import com.mellado.janken.jankenwebsite.repository.GlossaryTermRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import org.tinylog.Logger;

import java.util.List;

@CrossOrigin(origins = "http://localhost:3000")
@RestController
@RequestMapping("/api/glossary")
public class GlossaryTermController {

    @Autowired
    private GlossaryTermRepository glossaryTermRepository;

    @GetMapping
    public List<GlossaryTerms> getAllGlossaryTerms() {
        Logger.info("GET request received: Fetching all glossary terms.");
        List<GlossaryTerms> glossaryTerms = glossaryTermRepository.findAllByOrderByTermNameAsc();
        Logger.debug("Fetched {} glossary terms from the Janken database.", glossaryTerms.size());
        if (glossaryTerms.isEmpty()) {
            Logger.warn("No glossary terms found in the Janken database.");
        }
        Logger.info("Successfully retrieved glossary terms, sending response.");
        return glossaryTerms;
    }

}
