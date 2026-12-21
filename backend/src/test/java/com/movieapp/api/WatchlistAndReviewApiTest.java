package com.movieapp.api;

import com.movieapp.entity.Role;
import org.junit.jupiter.api.Test;
import org.springframework.http.MediaType;

import static org.hamcrest.Matchers.hasSize;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.delete;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.put;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

class WatchlistAndReviewApiTest extends ApiTestBase {

    @Test
    void watchlistIsPrivateToEachUser() throws Exception {
        String ann = tokenFor("Ann", Role.USER);
        String bob = tokenFor("Bob", Role.USER);

        mvc.perform(get("/api/watchlist")).andExpect(status().isUnauthorized());

        mvc.perform(post("/api/watchlist/1").header("Authorization", ann)).andExpect(status().isNoContent());
        mvc.perform(post("/api/watchlist/1").header("Authorization", ann)).andExpect(status().isNoContent()); // no duplicate
        mvc.perform(post("/api/watchlist/2").header("Authorization", ann)).andExpect(status().isNoContent());

        mvc.perform(get("/api/watchlist").header("Authorization", ann))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$", hasSize(2)));
        mvc.perform(get("/api/watchlist").header("Authorization", bob))
                .andExpect(jsonPath("$", hasSize(0)));

        mvc.perform(delete("/api/watchlist/1").header("Authorization", ann)).andExpect(status().isNoContent());
        mvc.perform(get("/api/watchlist").header("Authorization", ann))
                .andExpect(jsonPath("$", hasSize(1)))
                .andExpect(jsonPath("$[0].id").value(2));

        mvc.perform(post("/api/watchlist/999999").header("Authorization", ann)).andExpect(status().isNotFound());
    }

    @Test
    void reviewsFollowOwnershipRules() throws Exception {
        String ann = tokenFor("Ann", Role.USER);
        String bob = tokenFor("Bob", Role.USER);
        String admin = tokenFor("Admin", Role.ADMIN);

        mvc.perform(post("/api/movies/1/reviews").contentType(MediaType.APPLICATION_JSON)
                        .content("{\"rating\": 8}"))
                .andExpect(status().isUnauthorized());

        String body = mvc.perform(post("/api/movies/1/reviews").header("Authorization", ann)
                        .contentType(MediaType.APPLICATION_JSON).content("{\"rating\": 8, \"comment\": \" Great \"}"))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.comment").value("Great"))
                .andExpect(jsonPath("$.user.name").value("Ann"))
                .andReturn().getResponse().getContentAsString();
        long annReview = Long.parseLong(body.replaceAll("^\\{\"id\":(\\d+).*", "$1"));

        // One review per user per movie
        mvc.perform(post("/api/movies/1/reviews").header("Authorization", ann)
                        .contentType(MediaType.APPLICATION_JSON).content("{\"rating\": 3}"))
                .andExpect(status().isConflict());

        mvc.perform(post("/api/movies/1/reviews").header("Authorization", bob)
                        .contentType(MediaType.APPLICATION_JSON).content("{\"rating\": 11}"))
                .andExpect(status().isBadRequest());
        mvc.perform(post("/api/movies/1/reviews").header("Authorization", bob)
                        .contentType(MediaType.APPLICATION_JSON).content("{\"rating\": 5}"))
                .andExpect(status().isCreated());

        mvc.perform(get("/api/movies/1/reviews"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.count").value(2))
                .andExpect(jsonPath("$.average_rating").value(6.5));

        // Only the author may edit; author or admin may delete
        mvc.perform(put("/api/reviews/" + annReview).header("Authorization", bob)
                        .contentType(MediaType.APPLICATION_JSON).content("{\"rating\": 1}"))
                .andExpect(status().isForbidden());
        mvc.perform(put("/api/reviews/" + annReview).header("Authorization", ann)
                        .contentType(MediaType.APPLICATION_JSON).content("{\"rating\": 10}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.rating").value(10));
        mvc.perform(delete("/api/reviews/" + annReview).header("Authorization", bob))
                .andExpect(status().isForbidden());
        mvc.perform(delete("/api/reviews/" + annReview).header("Authorization", admin))
                .andExpect(status().isNoContent());

        mvc.perform(get("/api/movies/1/reviews")).andExpect(jsonPath("$.count").value(1));
    }
}
