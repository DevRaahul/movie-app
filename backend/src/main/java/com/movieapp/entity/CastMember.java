package com.movieapp.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/** One row of the "movie_cast" table: an actor in a movie. */
@Entity
@Table(name = "movie_cast")
@Getter
@Setter
@NoArgsConstructor
public class CastMember {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    // Many cast members belong to one movie (the movie_id column)
    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "movie_id")
    private Movie movie;

    @Column(nullable = false)
    private String name;

    @Column(name = "character_name")
    private String characterName;

    @Column(name = "profile_url", length = 500)
    private String profileUrl;

    @Column(name = "cast_order", nullable = false)
    private int castOrder;
}
