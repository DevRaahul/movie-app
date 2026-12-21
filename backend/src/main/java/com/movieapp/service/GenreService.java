package com.movieapp.service;

import com.movieapp.dto.GenreDto;
import com.movieapp.dto.MovieMapper;
import com.movieapp.repository.GenreRepository;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class GenreService {

    private final GenreRepository genreRepository;

    public GenreService(GenreRepository genreRepository) {
        this.genreRepository = genreRepository;
    }

    public List<GenreDto> getAll() {
        return genreRepository.findAll(Sort.by("name")).stream().map(MovieMapper::toDto).toList();
    }
}
