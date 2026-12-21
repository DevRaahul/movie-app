package com.movieapp.controller;

import com.movieapp.dto.GenreDto;
import com.movieapp.service.GenreService;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/genres")
public class GenreController {

    private final GenreService genreService;

    public GenreController(GenreService genreService) {
        this.genreService = genreService;
    }

    // GET /api/genres
    @GetMapping
    public List<GenreDto> all() {
        return genreService.getAll();
    }
}
