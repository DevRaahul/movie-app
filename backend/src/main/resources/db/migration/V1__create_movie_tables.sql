-- Flyway runs each V<number>__*.sql file once, in order, and records it in flyway_schema_history.
-- Never edit a migration after it has run: add a new V3__..., V4__... file instead.

CREATE TABLE genres (
    id   BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE movies (
    id           BIGINT AUTO_INCREMENT PRIMARY KEY,
    title        VARCHAR(255) NOT NULL,
    overview     TEXT,
    tagline      VARCHAR(500),
    poster_url   VARCHAR(500),
    backdrop_url VARCHAR(500),
    release_date DATE,
    runtime      INT,
    vote_average DOUBLE       NOT NULL DEFAULT 0,
    popularity   DOUBLE       NOT NULL DEFAULT 0,
    trailer_key  VARCHAR(50),
    INDEX idx_movies_popularity (popularity),
    INDEX idx_movies_release_date (release_date),
    INDEX idx_movies_title (title)
);

-- Many-to-many: a movie has many genres, a genre has many movies
CREATE TABLE movie_genres (
    movie_id BIGINT NOT NULL,
    genre_id BIGINT NOT NULL,
    PRIMARY KEY (movie_id, genre_id),
    CONSTRAINT fk_movie_genres_movie FOREIGN KEY (movie_id) REFERENCES movies (id) ON DELETE CASCADE,
    CONSTRAINT fk_movie_genres_genre FOREIGN KEY (genre_id) REFERENCES genres (id) ON DELETE CASCADE
);

-- One-to-many: a movie has many cast members
CREATE TABLE movie_cast (
    id             BIGINT AUTO_INCREMENT PRIMARY KEY,
    movie_id       BIGINT       NOT NULL,
    name           VARCHAR(255) NOT NULL,
    character_name VARCHAR(255),
    profile_url    VARCHAR(500),
    cast_order     INT          NOT NULL DEFAULT 0,
    CONSTRAINT fk_movie_cast_movie FOREIGN KEY (movie_id) REFERENCES movies (id) ON DELETE CASCADE
);
