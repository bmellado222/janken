package com.mellado.janken.jankenwebsite.controller;
import com.mellado.janken.jankenwebsite.entity.Articles;
import com.mellado.janken.jankenwebsite.repository.ArticleRepository;
import org.springframework.web.bind.annotation.*;
import org.tinylog.Logger;

import java.util.List;

@CrossOrigin(origins = "http://localhost:3000")
@RestController
@RequestMapping("/api/articles")
public class ArticleController {
    private final ArticleRepository articleRepository;

    public ArticleController(ArticleRepository articleRepository) {
        this.articleRepository = articleRepository;
    }

    @GetMapping
    public List<Articles> getAllArticles() {
        Logger.info("GET request received: Fetching all articles.");
        List<Articles> articles = articleRepository.findAllByOrderByDateCreatedDesc();
        Logger.debug("Fetched {} articles from the Janken database.", articles.size());
        if (articles.isEmpty()) {
            Logger.warn("No articles were found in the database.");
        }
        Logger.info("Successfully retrieved articles, sending response.");
        return articles;
    }
}
