package com.movieapp.api;

import com.movieapp.entity.Role;
import org.junit.jupiter.api.Test;
import org.springframework.http.MediaType;

import static org.hamcrest.Matchers.everyItem;
import static org.hamcrest.Matchers.hasItem;
import static org.hamcrest.Matchers.hasSize;
import static org.hamcrest.Matchers.lessThan;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.delete;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.put;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/** Uses the 100 seed movies that Flyway loads into the test database. */
class MovieApiTest extends ApiTestBase {

    private static final String NEW_MOVIE = """
            {"title": "Test Movie", "runtime": 90, "vote_average": 7.5, "genre_ids": [1],
             "cast": [{"name": "Ann", "character": "Hero"}, {"name": "Bob"}]}""";

    @Test
    void popularIsPagedAndPublic() throws Exception {
        mvc.perform(get("/api/movies/popular?page=2"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.page").value(2))
                .andExpect(jsonPath("$.results", hasSize(20)))
                .andExpect(jsonPath("$.total_results").value(100));
    }

    @Test
    void popularCanBeFilteredByGenre() throws Exception {
        mvc.perform(get("/api/movies/popular?genre=1"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.total_results", lessThan(100)));
    }

    @Test
    void searchIsCaseInsensitive() throws Exception {
        mvc.perform(get("/api/movies/search?query=SPIDER"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.results[*].title", everyItem(org.hamcrest.Matchers.containsStringIgnoringCase("spider"))));
    }

    @Test
    void detailsIncludeGenresAndTenCastMembers() throws Exception {
        mvc.perform(get("/api/movies/1"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.cast", hasSize(10)))
                .andExpect(jsonPath("$.cast[0].character").exists());
        mvc.perform(get("/api/movies/999999")).andExpect(status().isNotFound());
    }

    @Test
    void badInputGivesBadRequest() throws Exception {
        mvc.perform(get("/api/movies/popular?page=0")).andExpect(status().isBadRequest());
        mvc.perform(get("/api/movies/search?query=")).andExpect(status().isBadRequest());
        mvc.perform(get("/api/movies/abc")).andExpect(status().isBadRequest());
    }

    @Test
    void onlyAdminsCanChangeMovies() throws Exception {
        mvc.perform(post("/api/movies").contentType(MediaType.APPLICATION_JSON).content(NEW_MOVIE))
                .andExpect(status().isUnauthorized());
        mvc.perform(post("/api/movies").header("Authorization", tokenFor("User", Role.USER))
                        .contentType(MediaType.APPLICATION_JSON).content(NEW_MOVIE))
                .andExpect(status().isForbidden());
    }

    @Test
    void adminCanCreateEditAndDeleteAMovie() throws Exception {
        String admin = tokenFor("Admin", Role.ADMIN);

        String body = mvc.perform(post("/api/movies").header("Authorization", admin)
                        .contentType(MediaType.APPLICATION_JSON).content(NEW_MOVIE))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.cast", hasSize(2)))
                .andExpect(jsonPath("$.cast[0].name").value("Ann"))
                .andReturn().getResponse().getContentAsString();
        long id = Long.parseLong(body.replaceAll(".*?\"id\":(\\d+).*", "$1"));

        mvc.perform(put("/api/movies/" + id).header("Authorization", admin)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("""
                                {"title": "Renamed", "genre_ids": [2, 3], "cast": []}"""))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.title").value("Renamed"))
                .andExpect(jsonPath("$.genres", hasSize(2)))
                .andExpect(jsonPath("$.cast", hasSize(0)));

        mvc.perform(delete("/api/movies/" + id).header("Authorization", admin)).andExpect(status().isNoContent());
        mvc.perform(get("/api/movies/" + id)).andExpect(status().isNotFound());
    }

    @Test
    void creatingWithUnknownGenreOrBadRatingFails() throws Exception {
        String admin = tokenFor("Admin", Role.ADMIN);
        mvc.perform(post("/api/movies").header("Authorization", admin).contentType(MediaType.APPLICATION_JSON)
                        .content("""
                                {"title": "X", "genre_ids": [99999]}"""))
                .andExpect(status().isBadRequest());
        mvc.perform(post("/api/movies").header("Authorization", admin).contentType(MediaType.APPLICATION_JSON)
                        .content("""
                                {"title": "X", "vote_average": 11}"""))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.detail", org.hamcrest.Matchers.containsString("vote_average")));
    }

    @Test
    void newReleasesAreAlreadyReleasedNewestFirst() throws Exception {
        String body = mvc.perform(get("/api/movies/new-releases"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$", hasSize(10)))
                .andReturn().getResponse().getContentAsString();
        var dates = java.util.regex.Pattern.compile("\"release_date\":\"([0-9-]+)\"").matcher(body).results()
                .map(m -> java.time.LocalDate.parse(m.group(1))).toList();
        org.assertj.core.api.Assertions.assertThat(dates).allMatch(d -> !d.isAfter(java.time.LocalDate.now()));
        org.assertj.core.api.Assertions.assertThat(dates).isSortedAccordingTo(java.util.Comparator.reverseOrder());
    }

    @Test
    void genresArePublic() throws Exception {
        mvc.perform(get("/api/genres"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$[*].name", hasItem("Action")));
    }
}
