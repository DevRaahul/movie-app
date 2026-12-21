package com.movieapp.api;

import com.movieapp.entity.Role;
import com.movieapp.entity.User;
import com.movieapp.repository.UserRepository;
import com.movieapp.security.JwtService;
import org.junit.jupiter.api.BeforeEach;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.context.WebApplicationContext;

import static org.springframework.security.test.web.servlet.setup.SecurityMockMvcConfigurers.springSecurity;

/**
 * Base for API tests: starts the whole app against the test database and calls the real
 * endpoints with MockMvc. @Transactional rolls every test's changes back afterwards.
 */
@SpringBootTest
@ActiveProfiles("test")
@Transactional
abstract class ApiTestBase {

    @Autowired
    private WebApplicationContext context;
    @Autowired
    protected UserRepository userRepository;
    @Autowired
    private PasswordEncoder passwordEncoder;
    @Autowired
    private JwtService jwtService;

    protected MockMvc mvc;

    @BeforeEach
    void setUpMockMvc() {
        mvc = MockMvcBuilders.webAppContextSetup(context).apply(springSecurity()).build();
    }

    /** Creates a user directly in the database and returns a login token for them. */
    protected String tokenFor(String name, Role role) {
        User user = new User();
        user.setName(name);
        user.setEmail(name.toLowerCase() + System.nanoTime() + "@test.local");
        user.setPasswordHash(passwordEncoder.encode("password123"));
        user.setRole(role);
        userRepository.save(user);
        return "Bearer " + jwtService.createToken(user);
    }
}
