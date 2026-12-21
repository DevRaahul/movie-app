package com.movieapp.entity;

import jakarta.persistence.CascadeType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.JoinTable;
import jakarta.persistence.ManyToMany;
import jakarta.persistence.OneToMany;
import jakarta.persistence.OrderBy;
import jakarta.persistence.Table;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/**
 * One row of the "movies" table.
 * JPA/Hibernate maps each field to a column, so we read and write movies as Java objects.
 */
@Entity
@Table(name = "movies")
@Getter
@Setter
@NoArgsConstructor
public class Movie {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String title;

    @Column(columnDefinition = "TEXT")
    private String overview;

    @Column(length = 500)
    private String tagline;

    @Column(name = "poster_url", length = 500)
    private String posterUrl;

    @Column(name = "backdrop_url", length = 500)
    private String backdropUrl;

    @Column(name = "release_date")
    private LocalDate releaseDate;

    private Integer runtime;

    @Column(name = "vote_average", nullable = false)
    private double voteAverage;

    @Column(nullable = false)
    private double popularity;

    @Column(name = "trailer_key", length = 50)
    private String trailerKey;

    // Many-to-many through the movie_genres table
    @ManyToMany
    @JoinTable(
            name = "movie_genres",
            joinColumns = @JoinColumn(name = "movie_id"),
            inverseJoinColumns = @JoinColumn(name = "genre_id"))
    private Set<Genre> genres = new HashSet<>();

    // One-to-many: saving/deleting a movie also saves/deletes its cast
    @OneToMany(mappedBy = "movie", cascade = CascadeType.ALL, orphanRemoval = true)
    @OrderBy("castOrder ASC")
    private List<CastMember> cast = new ArrayList<>();

    /** Replaces the whole cast list, keeping both sides of the relationship in sync. */
    public void replaceCast(List<CastMember> newCast) {
        cast.clear();
        for (int i = 0; i < newCast.size(); i++) {
            CastMember member = newCast.get(i);
            member.setMovie(this);
            member.setCastOrder(i);
            cast.add(member);
        }
    }
}
